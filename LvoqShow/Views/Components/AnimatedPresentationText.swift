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
        let separatesInComposition = typographyDirection?.composition == .overlap
        return WordRestingPoseModifier(
            rotationDegrees: pose.rotationDegrees,
            offsetX: separatesInComposition ? 0 : pose.offsetX,
            offsetY: separatesInComposition ? 0 : pose.offsetY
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
        // Saved treatments can store a scale around 0.4. That size disappears on the external display.
        // Heroes above this size crowd the quieter words on the external display.
        return fontSize * CGFloat(min(max(scale, 0.85), 2.15))
    }

    private var proRenderQuality: ProTextRenderQuality {
        animationQuality == .live ? .live : .preview
    }

    private var shouldRenderAnimatedContent: Bool {
        animationProfile.hasAnimations || isInteractive
            || selectedTransitionTarget != nil || selectedEffectTarget != nil
            || selectedFontSizeTarget != nil
            || !wordFontSizeOverrides.isEmpty
            || typographyDirection != nil
    }

    private var hasWordColorMotion: Bool {
        typographyDirection?.wordColorsEnabled == true
            && !(typographyDirection?.wordColorCues.isEmpty ?? true)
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
            && (
                (animationProfile.hasPersistentEffects && transitionState.showsPersistentEffects)
                    || hasWordColorMotion
            )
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
        if animationProfile.hasPersistentEffects || hasWordColorMotion {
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
            .scaledToFitBox(availableSize)
        }
    }

    private var widthFill: CGFloat {
        let reference: CGFloat = (typographyDirection?.composition == .marquee) ? 132 : 156
        return min(0.86, max(0.42, fontSize / reference))
    }

    private func posterComposition(time: TimeInterval) -> some View {
        // One scale for the whole stack. Stretching each word to the full width
        // made short words huge and long words too small to read on the external display.
        VStack(spacing: max(8, fontSize * 0.08)) {
            ForEach(kineticWords) { item in
                kineticWord(item, time: time)
            }
        }
        .scaledToFitBox(availableSize)
    }

    private func marqueeComposition(time: TimeInterval) -> some View {
        let isQuiet = typographyDirection?.mood == .slow
        let gap = isQuiet ? max(28, fontSize * 0.46) : max(8, fontSize * 0.06)
        return HStack(spacing: gap) {
            ForEach(kineticWords) { item in
                kineticWord(item, time: time)
            }
        }
        .scaledToFitWidth(
            maxWidth: availableSize.width * (isQuiet ? 0.84 : widthFill),
            enabled: true,
            fillsWidth: !isQuiet
        )
    }

    /// The rotated word sits in its own column. The others stack beside it,
    /// so a steep angle cannot cover the rest of the line. The fitted scale is
    /// applied before anything is shown, so the entrance never plays at full size.
    private func overlapComposition(time: TimeInterval) -> some View {
        let words = kineticWords
        let accent = words.first { item in
            abs(restingPose(lineIndex: item.lineIndex, wordIndex: item.wordIndex)?.rotationDegrees ?? 0) > 12
        }
        let accentOffset = accent.flatMap { restingPose(lineIndex: $0.lineIndex, wordIndex: $0.wordIndex)?.offsetX } ?? -1
        let accentLeads = accentOffset <= 0
        let gap = max(48, fontSize * 0.85)

        return HStack(alignment: .center, spacing: gap) {
            if accentLeads, let accent {
                separatedOverlapWord(accent, time: time)
            }

            VStack(alignment: .center, spacing: gap) {
                ForEach(words.filter { $0.id != accent?.id }) { item in
                    separatedOverlapWord(item, time: time)
                }
            }

            if !accentLeads, let accent {
                separatedOverlapWord(accent, time: time)
            }
        }
        .scaledToFitBox(availableSize, defersUntilMeasured: true)
    }

    private func separatedOverlapWord(_ item: KineticWordPlacement, time: TimeInterval) -> some View {
        let degrees = restingPose(lineIndex: item.lineIndex, wordIndex: item.wordIndex)?.rotationDegrees ?? 0
        let size = resolvedFontSize(lineIndex: item.lineIndex, wordIndex: item.wordIndex)
        let slot = overlapInkSlot(text: item.text, fontSize: size, degrees: degrees)
        return kineticWord(item, time: time)
            .fixedSize()
            .frame(minWidth: slot.width, minHeight: slot.height)
    }

    /// The slot is at least the rotated ink, so a short steep word cannot spill into its neighbor.
    private func overlapInkSlot(text: String, fontSize: CGFloat, degrees: Double) -> CGSize {
        let theta = abs(degrees) * .pi / 180
        let width = max(fontSize * 0.8, CGFloat(max(text.count, 1)) * fontSize * 0.5)
        let height = fontSize * 1.05
        let inkWidth = width * abs(cos(theta)) + height * abs(sin(theta))
        let inkHeight = width * abs(sin(theta)) + height * abs(cos(theta))
        let margin = fontSize * 0.22
        return CGSize(width: inkWidth + margin, height: inkHeight + margin)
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
                    scopedTransitionWordCount: scopedTransitionWordCount,
                    time: time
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
        scopedTransitionWordCount: Int,
        time: TimeInterval
    ) -> some View {
        if transitionKind == .typewriter {
            typewriterTransitionView(
                word: word,
                lineIndex: lineIndex,
                wordIndex: wordIndex,
                globalWordIndex: globalWordIndex,
                totalWords: totalWords,
                intensity: transitionIntensity,
                speed: transitionSpeed,
                time: time
            )
        } else if animationProfile.transitionWordStagger {
            labeled.sequentialWordTransition(
                kind: transitionKind,
                globalProgress: transitionState.enterProgress,
                wordIndex: globalWordIndex,
                totalWords: totalWords,
                isExiting: transitionState.isExiting,
                intensity: transitionIntensity,
                speed: transitionSpeed,
                keepsLayout: typographyDirection?.mood == .slow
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
        speed: Double,
        time: TimeInterval
    ) -> some View {
        let wordFontSize = resolvedFontSize(lineIndex: lineIndex, wordIndex: wordIndex)
        let pose = restingPose(lineIndex: lineIndex, wordIndex: wordIndex)
        let wordFont = (pose?.fontFamily ?? configuration.fontFamily).font(
            size: wordFontSize,
            weight: pose?.fontWeight ?? configuration.fontWeight
        )
        let wordColor = resolvedWordColor(lineIndex: lineIndex, wordIndex: wordIndex, time: time)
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
                color: wordColor,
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
                    color: wordColor,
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
        let wordColor = resolvedWordColor(lineIndex: lineIndex, wordIndex: wordIndex, time: time)
        if kind.usesProLayerRendering {
            ProTextSegmentView(
                text: word,
                font: family.font(size: wordFontSize, weight: weight),
                color: wordColor,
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
                .foregroundStyle(wordColor)
                .modifier(AnimatedTextSegmentModifier(transform: transform))
        } else {
            Text(word)
                .font(family.font(size: wordFontSize, weight: weight))
                .tracking(tracking)
                .foregroundStyle(wordColor)
        }
    }

    private func resolvedWordColor(lineIndex: Int, wordIndex: Int, time: TimeInterval) -> Color {
        WordColorMotion.color(
            cue: typographyDirection?.colorCue(line: lineIndex, word: wordIndex),
            enabled: typographyDirection?.wordColorsEnabled == true,
            base: configuration.textColor,
            time: time,
            mood: typographyDirection?.mood ?? .upbeat,
            animating: isAnimating && !suppressesMotionEffects,
            reduceMotion: reduceMotion
        )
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

    func scaledToFitBox(_ maxSize: CGSize, defersUntilMeasured: Bool = false) -> some View {
        modifier(ScaledToFitBoxModifier(maxSize: maxSize, defersUntilMeasured: defersUntilMeasured))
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
    var defersUntilMeasured = false
    @State private var naturalSize: CGSize = .zero

    func body(content: Content) -> some View {
        let isReady = naturalSize.width > 0 && naturalSize.height > 0
            && maxSize.width > 0 && maxSize.height > 0
        content
            .fixedSize()
            .background {
                GeometryReader { proxy in
                    Color.clear
                        .preference(key: BoxFitSizePreferenceKey.self, value: proxy.size)
                }
            }
            .onPreferenceChange(BoxFitSizePreferenceKey.self) { newSize in
                var transaction = Transaction()
                transaction.disablesAnimations = true
                withTransaction(transaction) {
                    naturalSize = newSize
                }
            }
            .scaleEffect(scaleAmount, anchor: .center)
            .opacity(defersUntilMeasured && !isReady ? 0 : 1)
            .frame(width: maxSize.width, height: maxSize.height)
    }

    private var scaleAmount: CGFloat {
        guard naturalSize.width > 0, naturalSize.height > 0, maxSize.width > 0, maxSize.height > 0 else {
            return 1
        }
        return min(1, maxSize.width / naturalSize.width, maxSize.height / naturalSize.height)
    }
}
