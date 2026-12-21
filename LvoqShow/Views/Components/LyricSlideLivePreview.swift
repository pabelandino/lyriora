//
//  LyricSlideLivePreview.swift
//  Lyriora
//

import SwiftUI

enum LyricPreviewBackgroundStyle: Equatable {
    case borderOnly
    case settingsDefault(DefaultBackgroundSettings)
}

struct LyricSlideLivePreview: View {
    private static let placeholderSlideID = UUID()

    let slide: LyricSlide?
    let style: SlideTextStyle
    let language: LyricLanguage
    let scopeLabel: String
    var compact: Bool = false
    var previewText: String?
    var backgroundStyle: LyricPreviewBackgroundStyle = .settingsDefault(.default)
    var animationProfile: SlideAnimationProfile = SlideAnimationProfile()
    var selectedTransitionTarget: TextAnimationTarget?
    var selectedEffectTarget: TextAnimationTarget?
    var selectedFontSizeTarget: TextAnimationTarget?
    var wordFontSizeOverrides: [WordFontSizeOverride] = []
    var isAnimationPlaying: Bool = true
    var showsAnimations: Bool = false
    var isInteractive: Bool = false
    var transitionReplayToken: Int = 0
    var skipsTransitionOnSlideChange: Bool = false
    var onWordTap: ((Int, Int) -> Void)?
    var onTransitionReplay: (() -> Void)? = nil
    var editableStyle: Binding<SlideTextStyle>? = nil
    var onTextFrameFontCommitted: (() -> Void)? = nil
    var typographyDirection: SlideTypographyDirection? = nil
    var artDirectionCaption: String? = nil
    var onInspectArtDirection: (() -> Void)? = nil
    var wordColorsEnabled: Binding<Bool>? = nil
    var onGenerateArtDirection: ((LyricMotionMood, Bool) -> Void)? = nil

    @Environment(\.previewContainerSize) private var previewContainerSize
    @State private var isAdjustingTextFrame = false

    private var cornerRadius: CGFloat { compact ? 18 : 20 }
    private var compactHeight: CGFloat { 200 }

    private var displayText: String {
        previewText ?? slide?.text ?? ""
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
    }

    private var previewConfiguration: PresentationTextConfiguration {
        style.presentationConfiguration(isPreview: compact)
    }

    private var referenceCanvasSize: CGSize {
        PresentationLayout.textStylePreviewCanvasSize
    }

    private var resolvedContainerSize: CGSize {
        if let previewContainerSize, previewContainerSize.width > 1 {
            return previewContainerSize
        }
        return CGSize(width: 640, height: compact ? compactHeight : 400)
    }

    var body: some View {
        if compact {
            compactCanvasPreview
        } else {
            VStack(spacing: 12) {
                headerRow
                legacyPreviewCard
            }
            .frame(width: resolvedContainerSize.width, alignment: .center)
        }
    }

    @ViewBuilder
    private var headerRow: some View {
        HStack {
            Text(scopeLabel)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            Spacer()

            if let slide {
                Text(slide.tag.interfaceName)
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(.ultraThinMaterial, in: Capsule())
            }
        }
    }

    @ViewBuilder
    private var compactCanvasPreview: some View {
        GeometryReader { geometry in
            let fittedSize = geometry.size
            let canvas = referenceCanvasSize
            let scale = fittedSize.width / canvas.width

            ZStack {
                previewBackground
                    .frame(width: canvas.width, height: canvas.height)
                    .scaleEffect(scale)
                    .frame(width: fittedSize.width, height: fittedSize.height)

                if !displayText.isEmpty {
                    editorTextPreview(
                        text: displayText,
                        containerSize: canvas,
                        sizing: .exact,
                        scale: scale,
                        fittedSize: fittedSize
                    )
                } else {
                    Text("Select a slide or import lyrics to preview.")
                        .font(.callout)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(
                            backgroundStyle == .borderOnly
                                ? Color.secondary
                                : Color.white.opacity(0.65)
                        )
                        .padding(24)
                }
            }
            .frame(width: fittedSize.width, height: fittedSize.height)
            .clipShape(shape)
            .overlay {
                if backgroundStyle == .borderOnly {
                    shape.strokeBorder(Color.primary.opacity(0.18), lineWidth: 1.5)
                }
            }
            .overlay(alignment: .topLeading) {
                artDirectionOverlay
            }
            .overlay(alignment: .topTrailing) {
                if let onTransitionReplay, animationProfile.hasTransition {
                    Button(action: onTransitionReplay) {
                        Label("Replay", systemImage: "arrow.clockwise")
                            .font(.caption.weight(.semibold))
                            .labelStyle(.iconOnly)
                            .frame(width: 32, height: 32)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .padding(10)
                    .help("Replay transition")
                }
            }
        }
    }

    @ViewBuilder
    private var artDirectionOverlay: some View {
        if let onInspectArtDirection, let onGenerateArtDirection {
            TextStyleArtDirectionControls(
                caption: artDirectionCaption,
                wordColorsEnabled: wordColorsEnabled ?? .constant(false),
                onInspect: onInspectArtDirection,
                onGenerate: onGenerateArtDirection
            )
            .padding(10)
        }
    }

    @ViewBuilder
    private var referenceCanvasPreview: some View {
        let canvas = referenceCanvasSize
        let aspect = canvas.width / max(canvas.height, 1)

        Color.clear
            .aspectRatio(aspect, contentMode: .fit)
            .overlay {
                GeometryReader { geometry in
                    let fittedSize = geometry.size
                    let scale = fittedSize.width / canvas.width

                    ZStack {
                        previewBackground
                            .frame(width: canvas.width, height: canvas.height)
                            .scaleEffect(scale)
                            .frame(width: fittedSize.width, height: fittedSize.height)

                        if !displayText.isEmpty {
                            editorTextPreview(
                                text: displayText,
                                containerSize: canvas,
                                sizing: .exact,
                                scale: scale,
                                fittedSize: fittedSize
                            )
                        } else {
                            Text("Select a slide or import lyrics to preview.")
                                .font(.callout)
                                .multilineTextAlignment(.center)
                                .foregroundStyle(
                                    backgroundStyle == .borderOnly
                                        ? Color.secondary
                                        : Color.white.opacity(0.65)
                                )
                                .padding(24)
                        }
                    }
                    .frame(width: fittedSize.width, height: fittedSize.height)
                }
            }
            .clipShape(shape)
            .overlay {
                if backgroundStyle == .borderOnly {
                    shape.strokeBorder(Color.primary.opacity(0.18), lineWidth: 1.5)
                }
            }
            .overlay(alignment: .topTrailing) {
                if let onTransitionReplay, animationProfile.hasTransition {
                    Button(action: onTransitionReplay) {
                        Label("Replay", systemImage: "arrow.clockwise")
                            .font(.caption.weight(.semibold))
                            .labelStyle(.iconOnly)
                            .frame(width: 32, height: 32)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                    .buttonStyle(.plain)
                    .padding(10)
                    .help("Replay transition")
                }
            }
            .contentShape(shape)
    }

    @ViewBuilder
    private var legacyPreviewCard: some View {
        let size = resolvedContainerSize

        ZStack {
            previewBackground

            previewCardContent(containerSize: size, sizing: .scaledApproximation)
        }
        .frame(width: size.width, height: size.height)
        .clipShape(shape)
        .overlay {
            if backgroundStyle == .borderOnly {
                shape.strokeBorder(Color.primary.opacity(0.18), lineWidth: 1.5)
            }
        }
    }

    @ViewBuilder
    private var previewBackground: some View {
        switch backgroundStyle {
        case .borderOnly:
            Color.clear
        case .settingsDefault(let settings):
            PresentationBackgroundLayer(
                background: nil,
                defaultBackgroundSettings: settings,
                blurDefaultBackground: false
            )
        }
    }

    @ViewBuilder
    private func previewCardContent(
        containerSize: CGSize,
        sizing: EditorPreviewSizing
    ) -> some View {
        if !displayText.isEmpty {
            editorTextPreview(
                text: displayText,
                containerSize: containerSize,
                sizing: sizing,
                scale: 1,
                fittedSize: containerSize
            )
        } else {
            Text("Select a slide or import lyrics to preview.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(backgroundStyle == .borderOnly ? Color.secondary : Color.white.opacity(0.65))
                .padding(24)
                .frame(width: containerSize.width, height: containerSize.height, alignment: .center)
        }
    }

    @ViewBuilder
    private func editorTextPreview(
        text: String,
        containerSize: CGSize,
        sizing: EditorPreviewSizing,
        scale: CGFloat,
        fittedSize: CGSize
    ) -> some View {
        let activeConfiguration: PresentationTextConfiguration = {
            switch sizing {
            case .exact:
                previewConfiguration
            case .scaledApproximation:
                previewConfiguration.scaledApproximation(for: containerSize)
            }
        }()

        let fittingSize = TextFrameGeometry.fittingSize(
            canvas: containerSize,
            textFrame: activeConfiguration.textFrame,
            horizontalPaddingRatio: activeConfiguration.horizontalPaddingRatio,
            verticalPaddingRatio: activeConfiguration.verticalPaddingRatio
        )
        let fontSize: CGFloat = {
            switch sizing {
            case .exact:
                if !activeConfiguration.isAdaptiveScalingEnabled {
                    return activeConfiguration.maxFontSize
                }
                return PresentationTextMeasurer.fittingFontSize(
                    text: text,
                    in: fittingSize,
                    configuration: activeConfiguration
                )
            case .scaledApproximation:
                return PresentationTextMeasurer.fittingFontSize(
                    text: text,
                    in: fittingSize,
                    configuration: activeConfiguration
                )
            }
        }()
        let metrics = TextFrameGeometry.metrics(
            text: text,
            fontSize: fontSize,
            configuration: activeConfiguration,
            canvas: containerSize,
            wordFontSizeOverrides: wordFontSizeOverrides,
            typographyDirection: typographyDirection
        )

        let textLayer = SlideTransitionTextContainer(
            slideID: slide?.id ?? Self.placeholderSlideID,
            text: text,
            playsTransition: showsAnimations && animationProfile.hasTransition,
            transitionSpeed: animationProfile.previewTransitionSpeed(selectedTarget: selectedTransitionTarget),
            transitionWordStagger: animationProfile.transitionWordStagger,
            replayToken: transitionReplayToken,
            skipsTransitionOnSlideChange: skipsTransitionOnSlideChange
        ) { transitionState, displayedText in
            let restingTransition = isAdjustingTextFrame ? SlideTransitionState() : transitionState
            if showsAnimations || isInteractive {
                AnimatedPresentationText(
                    text: displayedText,
                    configuration: activeConfiguration,
                    availableSize: metrics.boxSize,
                    fontSize: fontSize,
                    animationProfile: animationProfile,
                    transitionState: restingTransition,
                    selectedTransitionTarget: selectedTransitionTarget,
                    selectedEffectTarget: selectedEffectTarget,
                    isAnimating: showsAnimations && isAnimationPlaying && !isAdjustingTextFrame,
                    animationQuality: .preview,
                    isInteractive: isInteractive,
                    suppressesMotionEffects: isAdjustingTextFrame,
                    scalesToFitWidth: activeConfiguration.isAdaptiveScalingEnabled,
                    wordFontSizeOverrides: wordFontSizeOverrides,
                    typographyDirection: typographyDirection,
                    selectedFontSizeTarget: selectedFontSizeTarget,
                    onSelectionTap: onWordTap
                )
            } else {
                ExplicitLinePresentationText(
                    lines: PresentationTextMeasurer.explicitLines(from: displayedText),
                    fontSize: fontSize,
                    configuration: activeConfiguration,
                    availableSize: metrics.boxSize,
                    scalesToFitWidth: activeConfiguration.isAdaptiveScalingEnabled
                )
            }
        }

        Group {
            if let editableStyle {
                TextFrameEditorCanvas(
                    style: editableStyle,
                    metrics: metrics,
                    configuration: activeConfiguration,
                    text: text,
                    canvasSize: containerSize,
                    chromeScale: scale,
                    wordFontSizeOverrides: wordFontSizeOverrides,
                    typographyDirection: typographyDirection,
                    onInteractionChange: { isAdjusting in
                        isAdjustingTextFrame = isAdjusting
                    },
                    onFontMetricsCommitted: {
                        onTextFrameFontCommitted?()
                    }
                ) {
                    textLayer
                }
            } else {
                SlideTextBlockPosition(
                    metrics: metrics,
                    canvasSize: containerSize,
                    alignment: activeConfiguration.contentAlignment
                ) {
                    textLayer
                }
            }
        }
        .scaleEffect(scale)
        .frame(width: fittedSize.width, height: fittedSize.height)
        .allowsHitTesting(isInteractive)
    }
}
