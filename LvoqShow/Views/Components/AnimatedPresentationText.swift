//
//  AnimatedPresentationText.swift
//  Lyriora
//

import SwiftUI

struct AnimatedPresentationText: View {
    let text: String
    let configuration: PresentationTextConfiguration
    let availableSize: CGSize
    let fontSize: CGFloat
    var animationProfile: SlideAnimationProfile = SlideAnimationProfile()
    var transitionState: SlideTransitionState = SlideTransitionState()
    var selectedTransitionTarget: TextAnimationTarget?
    var selectedEffectTarget: TextAnimationTarget?
    var isAnimating: Bool = true
    var animationQuality: PresentationAnimationQuality = .preview
    var isInteractive: Bool = false
    /// Drops enter motion and pro effects so a layout drag edits the resting frame.
    var suppressesMotionEffects: Bool = false
    var scalesToFitWidth: Bool = false
    var wordFontSizeOverrides: [WordFontSizeOverride] = []
    var typographyDirection: SlideTypographyDirection? = nil
    var selectedFontSizeTarget: TextAnimationTarget? = nil
    var onSelectionTap: ((Int, Int) -> Void)?

    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let parsed: ParsedSlideText

    init(
        text: String,
        configuration: PresentationTextConfiguration,
        availableSize: CGSize,
        fontSize: CGFloat,
        animationProfile: SlideAnimationProfile = SlideAnimationProfile(),
        transitionState: SlideTransitionState = SlideTransitionState(),
        selectedTransitionTarget: TextAnimationTarget? = nil,
        selectedEffectTarget: TextAnimationTarget? = nil,
        isAnimating: Bool = true,
        animationQuality: PresentationAnimationQuality = .preview,
        isInteractive: Bool = false,
        suppressesMotionEffects: Bool = false,
        scalesToFitWidth: Bool = false,
        wordFontSizeOverrides: [WordFontSizeOverride] = [],
        typographyDirection: SlideTypographyDirection? = nil,
        selectedFontSizeTarget: TextAnimationTarget? = nil,
        onSelectionTap: ((Int, Int) -> Void)? = nil
    ) {
        self.text = text
        self.configuration = configuration
        self.availableSize = availableSize
        self.fontSize = fontSize
        self.animationProfile = animationProfile
        self.transitionState = transitionState
        self.selectedTransitionTarget = selectedTransitionTarget
        self.selectedEffectTarget = selectedEffectTarget
        self.isAnimating = isAnimating
        self.animationQuality = animationQuality
        self.isInteractive = isInteractive
        self.suppressesMotionEffects = suppressesMotionEffects
        self.scalesToFitWidth = scalesToFitWidth
        self.wordFontSizeOverrides = wordFontSizeOverrides
        self.typographyDirection = typographyDirection
        self.selectedFontSizeTarget = selectedFontSizeTarget
        self.onSelectionTap = onSelectionTap
        self.parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: text))
    }

    private func restingPose(lineIndex: Int, wordIndex: Int) -> WordTypographyPose? {
        typographyDirection?.pose(line: lineIndex, word: wordIndex)
    }

    private func wordMotionPose(lineIndex: Int, wordIndex: Int) -> WordRestingPoseModifier {
        guard !suppressesMotionEffects, let pose = restingPose(lineIndex: lineIndex, wordIndex: wordIndex) else {
            return WordRestingPoseModifier(rotationDegrees: 0, offsetX: 0, offsetY: 0)
        }
        return WordRestingPoseModifier(
            rotationDegrees: pose.rotationDegrees,
            offsetX: pose.offsetX,
            offsetY: pose.offsetY
        )
    }

    private func linePose(lineIndex: Int) -> LineRestingPoseModifier {
        let treatment = suppressesMotionEffects ? nil : typographyDirection?.lineTreatment(line: lineIndex)
        return LineRestingPoseModifier(
            alignment: treatment?.alignment,
            rotationDegrees: treatment?.rotationDegrees ?? 0,
            maxWidth: availableSize.width
        )
    }

    private func resolvedFontSize(lineIndex: Int, wordIndex: Int) -> CGFloat {
        if let override = WordFontSizeResolver.override(
            for: lineIndex,
            word: wordIndex,
            in: wordFontSizeOverrides
        ) {
            return CGFloat(override.fontSize)
        }
        let scale = restingPose(lineIndex: lineIndex, wordIndex: wordIndex)?.fontScale ?? 1
        return fontSize * CGFloat(min(max(scale, 0.35), 3.4))
    }

    private var proRenderQuality: ProTextRenderQuality {
        animationQuality == .live ? .live : .preview
    }

    private var shouldRenderAnimatedContent: Bool {
        animationProfile.hasAnimations || isInteractive
            || selectedTransitionTarget != nil || selectedEffectTarget != nil
            || selectedFontSizeTarget != nil
            || !wordFontSizeOverrides.isEmpty
    }

    private var allowsEffectTimelineUpdates: Bool {
        // External/live output runs in a separate UIWindowScene whose phase is often
        // not `.active` while the iPad window has focus — keep live effects running.
        animationQuality == .live || scenePhase == .active
    }

    private var shouldRunEffectTimeline: Bool {
        !suppressesMotionEffects
            && isAnimating
            && !reduceMotion
            && allowsEffectTimelineUpdates
            && animationProfile.hasPersistentEffects
            && transitionState.showsPersistentEffects
    }

    var body: some View {
        if shouldRenderAnimatedContent {
            animatedBody
        } else {
            ExplicitLinePresentationText(
                lines: PresentationTextMeasurer.explicitLines(from: text),
                fontSize: fontSize,
                configuration: configuration,
                availableSize: availableSize,
                scalesToFitWidth: scalesToFitWidth
            )
        }
    }

    @ViewBuilder
    private var animatedBody: some View {
        if animationProfile.hasPersistentEffects {
            TimelineView(
                .animation(
                    minimumInterval: animationQuality.effectFrameInterval,
                    paused: !shouldRunEffectTimeline
                )
            ) { context in
                textStack(time: context.date.timeIntervalSinceReferenceDate)
            }
        } else {
            textStack(time: 0)
        }
    }

    @ViewBuilder
    private func textStack(time: TimeInterval) -> some View {
        compositionBody(time: time)
        .frame(width: availableSize.width, height: availableSize.height, alignment: configuration.contentAlignment)
        .rotationEffect(.degrees(suppressesMotionEffects ? 0 : (typographyDirection?.blockRotationDegrees ?? 0)))
        .shadow(
            color: configuration.shadowEnabled
                ? configuration.shadowColor.opacity(configuration.shadowOpacity)
                : .clear,
            radius: configuration.shadowRadius,
            y: configuration.shadowYOffset
        )
    }

    @ViewBuilder
    private func compositionBody(time: TimeInterval) -> some View {
        switch typographyDirection?.composition ?? .flow {
        case .poster:
            posterComposition(time: time)
        case .marquee:
            marqueeComposition(time: time)
        case .overlap:
            overlapComposition(time: time)
        case .flow, .contrast:
            VStack(spacing: configuration.lineSpacing) {
                ForEach(Array(parsed.paragraphLineRanges.enumerated()), id: \.offset) { paragraphIndex, lineRange in
                    paragraphGroupView(
                        paragraphIndex: paragraphIndex,
                        lineRange: lineRange,
                        time: time
                    )
                }
            }
        }
    }

    private var widthFill: CGFloat {
        let reference: CGFloat = (typographyDirection?.composition == .marquee) ? 132 : 156
        return min(0.96, max(0.42, fontSize / reference))
    }

    private func posterComposition(time: TimeInterval) -> some View {
        VStack(spacing: -max(8, fontSize * 0.06)) {
            ForEach(kineticWords) { item in
                kineticWord(item, time: time)
                    .scaledToFitWidth(
                        maxWidth: availableSize.width * widthFill,
                        enabled: true,
                        fillsWidth: true
                    )
            }
        }
        .scaledToFitBox(availableSize)
    }

    private func marqueeComposition(time: TimeInterval) -> some View {
        HStack(spacing: max(8, fontSize * 0.06)) {
            ForEach(kineticWords) { item in
                kineticWord(item, time: time)
            }
        }
        .scaledToFitWidth(
            maxWidth: availableSize.width * widthFill,
            enabled: true,
            fillsWidth: true
        )
    }

    private func overlapComposition(time: TimeInterval) -> some View {
        ZStack {
            ForEach(kineticWords) { item in
                kineticWord(item, time: time)
                    .fixedSize()
            }
        }
        .scaledToFitBox(availableSize)
    }

    private func kineticWord(_ item: KineticWordPlacement, time: TimeInterval) -> some View {
        wordView(
            word: item.text,
            lineIndex: item.lineIndex,
            wordIndex: item.wordIndex,
            paragraphIndex: parsed.paragraphIndex(forLine: item.lineIndex),
            time: time,
            suppressWordMotion: false
        )
    }

    private var kineticWords: [KineticWordPlacement] {
        parsed.lines.enumerated().flatMap { line, words in
            words.enumerated().map { word, text in
                KineticWordPlacement(lineIndex: line, wordIndex: word, text: text)
            }
        }
    }

    @ViewBuilder
    private func paragraphGroupView(
        paragraphIndex: Int,
        lineRange: Range<Int>,
        time: TimeInterval
    ) -> some View {
        let paragraphUsesContainer = false

        VStack(spacing: configuration.lineSpacing) {
            ForEach(Array(lineRange), id: \.self) { lineIndex in
                if parsed.lines[lineIndex].isEmpty {
                    emptyLinePlaceholder
                } else {
                    lineGroupView(
                        lineIndex: lineIndex,
                        paragraphIndex: paragraphIndex,
                        time: time,
                        suppressWordMotion: paragraphUsesContainer
                    )
                }
            }
        }
    }

    @ViewBuilder
    private func lineGroupView(
        lineIndex: Int,
        paragraphIndex: Int,
        time: TimeInterval,
        suppressWordMotion: Bool
    ) -> some View {
        let words = parsed.lines[lineIndex]

        HStack(spacing: fontSize * 0.22) {
            ForEach(Array(words.enumerated()), id: \.offset) { wordIndex, word in
                wordView(
                    word: word,
                    lineIndex: lineIndex,
                    wordIndex: wordIndex,
                    paragraphIndex: paragraphIndex,
                    time: time,
                    suppressWordMotion: suppressWordMotion
                )
                .fixedSize(horizontal: true, vertical: false)
            }
        }
        .scaledToFitWidth(maxWidth: availableSize.width, enabled: true)
        .modifier(linePose(lineIndex: lineIndex))
    }

    @ViewBuilder
    private func wordView(
        word: String,
        lineIndex: Int,
        wordIndex: Int,
        paragraphIndex: Int,
        time: TimeInterval,
        suppressWordMotion: Bool
    ) -> some View {
        let matchesTransition = selectedTransitionTarget.map {
            TextAnimationSelectionResolver.matches(
                target: $0,
                lineIndex: lineIndex,
                wordIndex: wordIndex,
                parsed: parsed
            )
        } ?? false

        let matchesEffect = selectedEffectTarget.map {
            TextAnimationSelectionResolver.matches(
                target: $0,
                lineIndex: lineIndex,
                wordIndex: wordIndex,
                parsed: parsed
            )
        } ?? false

        let matchesFontSize = selectedFontSizeTarget.map {
            TextAnimationSelectionResolver.matches(
                target: $0,
                lineIndex: lineIndex,
                wordIndex: wordIndex,
                parsed: parsed
            )
        } ?? false

        let isSelected = matchesTransition || matchesEffect || matchesFontSize
        let selectionColor: Color = {
            if matchesTransition && matchesEffect {
                return .accentColor
            }
            if matchesFontSize && (matchesTransition || matchesEffect) {
                return .orange
            }
            if matchesFontSize {
                return .orange
            }
            return matchesTransition ? .blue : .purple
        }()

        let resolvedEffect = animationProfile.resolvedEffectAnimation(
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            paragraphIndex: paragraphIndex,
            parsed: parsed
        )
        let effectKind = suppressesMotionEffects ? TextAnimationKind.none : (resolvedEffect?.kind ?? .none)
        let segmentIndex = animationProfile.effectSegmentIndex(
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            paragraphIndex: paragraphIndex,
            parsed: parsed
        )
        let intensity = resolvedEffect?.intensity ?? animationProfile.effectIntensity
        let speed = resolvedEffect?.speed ?? animationProfile.effectSpeed
        let showsPersistentEffect = transitionState.showsPersistentEffects && effectKind != .none
        let globalWordIndex = parsed.globalWordIndex(lineIndex: lineIndex, wordIndex: wordIndex)
        let totalWords = max(1, parsed.totalWordCount)

        let resolvedTransition = animationProfile.resolvedTransitionAnimation(
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            paragraphIndex: paragraphIndex,
            parsed: parsed
        )
        let transitionKind = suppressesMotionEffects ? TextAnimationKind.none : (resolvedTransition?.kind ?? .none)
        let transitionIntensity = resolvedTransition?.intensity ?? animationProfile.transitionIntensity
        let transitionSpeed = resolvedTransition?.speed ?? animationProfile.transitionSpeed
        let transitionSegmentIndex = animationProfile.transitionSegmentIndex(
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            paragraphIndex: paragraphIndex,
            parsed: parsed
        )
        let scopedTransitionWordCount = animationProfile.transitionWordCount(
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            paragraphIndex: paragraphIndex,
            parsed: parsed
        )

        let coreLabel = wordCoreLabel(
            word: word,
            lineIndex: lineIndex,
            wordIndex: wordIndex,
            kind: showsPersistentEffect ? effectKind : .none,
            segmentIndex: segmentIndex,
            time: time,
            intensity: intensity,
            speed: speed
        )

        let labeled = coreLabel
            .padding(.horizontal, isSelected ? 2 : 0)
            .padding(.vertical, isSelected ? 1 : 0)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(selectionColor.opacity(0.22))
                        .overlay {
                            RoundedRectangle(cornerRadius: 6, style: .continuous)
                                .strokeBorder(selectionColor.opacity(0.55), lineWidth: 1)
                        }
                }
            }

        Group {
            if transitionKind != .none {
                transitionWrappedLabel(
                    labeled: labeled,
                    word: word,
                    lineIndex: lineIndex,
                    wordIndex: wordIndex,
                    transitionKind: transitionKind,
                    transitionIntensity: transitionIntensity,
                    transitionSpeed: transitionSpeed,
                    globalWordIndex: globalWordIndex,
                    transitionSegmentIndex: transitionSegmentIndex,
                    totalWords: totalWords,
                    scopedTransitionWordCount: scopedTransitionWordCount
                )
            } else {
                labeled
            }
        }
        .modifier(wordMotionPose(lineIndex: lineIndex, wordIndex: wordIndex))
        .contentShape(Rectangle())
        .onTapGesture {
            guard isInteractive else { return }
            onSelectionTap?(lineIndex, wordIndex)
        }
    }

    @ViewBuilder
    private func transitionWrappedLabel(
        labeled: some View,
        word: String,
        lineIndex: Int,
        wordIndex: Int,
        transitionKind: TextAnimationKind,
        transitionIntensity: Double,
        transitionSpeed: Double,
        globalWordIndex: Int,
        transitionSegmentIndex: Int,
        totalWords: Int,
        scopedTransitionWordCount: Int
    ) -> some View {
        if transitionKind == .typewriter {
            typewriterTransitionView(
                word: word,
                lineIndex: lineIndex,
                wordIndex: wordIndex,
                globalWordIndex: globalWordIndex,
                totalWords: totalWords,
                intensity: transitionIntensity,
                speed: transitionSpeed
            )
        } else if animationProfile.transitionWordStagger {
            labeled.sequentialWordTransition(
                kind: transitionKind,
                globalProgress: transitionState.enterProgress,
                wordIndex: globalWordIndex,
                totalWords: totalWords,
                isExiting: transitionState.isExiting,
                intensity: transitionIntensity,
                speed: transitionSpeed
            )
        } else {
            let usesSpatialLayout = transitionKind.usesSpatialTransitionLayout
            labeled.slideTransitionEffect(
                kind: transitionKind,
                progress: transitionState.enterProgress,
                isExiting: transitionState.isExiting,
                segmentIndex: usesSpatialLayout ? transitionSegmentIndex : 0,
                totalWords: usesSpatialLayout ? scopedTransitionWordCount : 1,
                intensity: transitionIntensity,
                speed: transitionSpeed
            )
        }
    }

    @ViewBuilder
    private func typewriterTransitionView(
        word: String,
        lineIndex: Int,
        wordIndex: Int,
        globalWordIndex: Int,
        totalWords: Int,
        intensity: Double,
        speed: Double
    ) -> some View {
        let wordFontSize = resolvedFontSize(lineIndex: lineIndex, wordIndex: wordIndex)
        let pose = restingPose(lineIndex: lineIndex, wordIndex: wordIndex)
        let wordFont = (pose?.fontFamily ?? configuration.fontFamily).font(
            size: wordFontSize,
            weight: pose?.fontWeight ?? configuration.fontWeight
        )
        let localProgress: Double = {
            if animationProfile.transitionWordStagger {
                return TextAnimationEffects.sequentialWordLocalProgress(
                    globalProgress: transitionState.enterProgress,
                    wordIndex: globalWordIndex,
                    totalWords: totalWords,
                    isExiting: transitionState.isExiting,
                    speed: speed
                )
            }
            return transitionState.enterProgress
        }()

        if localProgress < 0 {
            TypewriterRevealText(
                text: word,
                progress: 0,
                font: wordFont,
                color: configuration.textColor,
                showsCursor: false
            )
            .opacity(0)
            .frame(maxWidth: 0)
            .clipped()
            .allowsHitTesting(false)
        } else {
            EmptyView()
                .typewriterTransition(
                    text: word,
                    progress: localProgress,
                    font: wordFont,
                    color: configuration.textColor,
                    showsCursor: !transitionState.isExiting
                )
        }
    }

    @ViewBuilder
    private func wordCoreLabel(
        word: String,
        lineIndex: Int,
        wordIndex: Int,
        kind: TextAnimationKind,
        segmentIndex: Int,
        time: TimeInterval,
        intensity: Double,
        speed: Double
    ) -> some View {
        let wordFontSize = resolvedFontSize(lineIndex: lineIndex, wordIndex: wordIndex)
        let pose = restingPose(lineIndex: lineIndex, wordIndex: wordIndex)
        let family = pose?.fontFamily ?? configuration.fontFamily
        let weight = pose?.fontWeight ?? configuration.fontWeight
        let tracking = pose?.tracking ?? 0
        if kind.usesProLayerRendering {
            ProTextSegmentView(
                text: word,
                font: family.font(size: wordFontSize, weight: weight),
                color: configuration.textColor,
                kind: kind,
                time: time,
                segmentIndex: segmentIndex,
                intensity: intensity,
                speed: speed,
                renderQuality: proRenderQuality
            )
        } else if kind != .none {
            let transform = TextAnimationEffects.transform(
                kind: kind,
                time: time,
                segmentIndex: segmentIndex,
                intensity: intensity,
                speed: speed
            )
            Text(word)
                .font(family.font(size: wordFontSize, weight: weight))
                .tracking(tracking)
                .foregroundStyle(configuration.textColor)
                .modifier(AnimatedTextSegmentModifier(transform: transform))
        } else {
            Text(word)
                .font(family.font(size: wordFontSize, weight: weight))
                .tracking(tracking)
                .foregroundStyle(configuration.textColor)
        }
    }

    private var emptyLinePlaceholder: some View {
        Text(" ")
            .font(configuration.font(size: fontSize))
            .opacity(0)
            .frame(maxWidth: availableSize.width)
    }
}

private struct KineticWordPlacement: Identifiable {
    let lineIndex: Int
    let wordIndex: Int
    let text: String

    var id: String { "\(lineIndex)-\(wordIndex)-\(text)" }
}

private extension View {
    func scaledToFitWidth(maxWidth: CGFloat, enabled: Bool, fillsWidth: Bool = false) -> some View {
        modifier(ScaledToFitWidthModifier(maxWidth: maxWidth, enabled: enabled, fillsWidth: fillsWidth))
    }

    func scaledToFitBox(_ maxSize: CGSize) -> some View {
        modifier(ScaledToFitBoxModifier(maxSize: maxSize))
    }
}

private struct ScaledToFitWidthModifier: ViewModifier {
    let maxWidth: CGFloat
    let enabled: Bool
    var fillsWidth: Bool = false

    @State private var naturalSize: CGSize = .zero

    func body(content: Content) -> some View {
        let fitted = fittedSize
        content
            .fixedSize(horizontal: true, vertical: false)
            .background {
                GeometryReader { proxy in
                    Color.clear
                        .preference(key: WidthFitSizePreferenceKey.self, value: proxy.size)
                }
            }
            .onPreferenceChange(WidthFitSizePreferenceKey.self) { naturalSize = $0 }
            .scaleEffect(scaleAmount, anchor: .center)
            .frame(width: fillsWidth ? fitted.width : nil, height: fillsWidth ? fitted.height : nil)
            .frame(maxWidth: fillsWidth ? nil : maxWidth)
    }

    private var scaleAmount: CGFloat {
        guard enabled, naturalSize.width > 0, maxWidth > 0 else { return 1 }
        if fillsWidth { return maxWidth / naturalSize.width }
        guard naturalSize.width > maxWidth else { return 1 }
        return maxWidth / naturalSize.width
    }

    private var fittedSize: CGSize {
        CGSize(width: naturalSize.width * scaleAmount, height: naturalSize.height * scaleAmount)
    }
}

private struct WidthFitSizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero

    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        let next = nextValue()
        if next.width > 0 { value = next }
    }
}

private struct BoxFitSizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero

    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        let next = nextValue()
        if next.width > 0 { value = next }
    }
}

private struct ScaledToFitBoxModifier: ViewModifier {
    let maxSize: CGSize
    @State private var naturalSize: CGSize = .zero

    func body(content: Content) -> some View {
        content
            .fixedSize()
            .background {
                GeometryReader { proxy in
                    Color.clear
                        .preference(key: BoxFitSizePreferenceKey.self, value: proxy.size)
                }
            }
            .onPreferenceChange(BoxFitSizePreferenceKey.self) { naturalSize = $0 }
            .scaleEffect(scaleAmount, anchor: .center)
            .frame(width: maxSize.width, height: maxSize.height)
    }

    private var scaleAmount: CGFloat {
        guard naturalSize.width > 0, naturalSize.height > 0, maxSize.width > 0, maxSize.height > 0 else {
            return 1
        }
        return min(1, maxSize.width / naturalSize.width, maxSize.height / naturalSize.height)
    }
}
