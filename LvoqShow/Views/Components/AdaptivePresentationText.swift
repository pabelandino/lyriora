//
//  AdaptivePresentationText.swift
//  Lyriora
//

import SwiftUI

struct AdaptivePresentationText: View {
    let text: String
    let configuration: PresentationTextConfiguration
    var animationProfile: SlideAnimationProfile = SlideAnimationProfile()
    var wordFontSizeOverrides: [WordFontSizeOverride] = []
    var typographyDirection: SlideTypographyDirection? = nil
    var slideID: UUID = AdaptivePresentationText.placeholderSlideID
    var presentationToken: Int = 0
    var isAnimating: Bool = true
    var animationQuality: PresentationAnimationQuality = .preview

    static let placeholderSlideID = UUID()

    private var lines: [String] {
        PresentationTextMeasurer.explicitLines(from: text)
    }

    var body: some View {
        GeometryReader { geometry in
            let canvas = geometry.size
            let fittingSize = TextFrameGeometry.fittingSize(
                canvas: canvas,
                textFrame: configuration.textFrame,
                horizontalPaddingRatio: configuration.horizontalPaddingRatio,
                verticalPaddingRatio: configuration.verticalPaddingRatio
            )
            let fontSize = configuration.isAdaptiveScalingEnabled
                ? PresentationTextMeasurer.fittingFontSize(
                    text: text,
                    in: fittingSize,
                    configuration: configuration
                )
                : configuration.maxFontSize
            let metrics = TextFrameGeometry.metrics(
                text: text,
                fontSize: fontSize,
                configuration: configuration,
                canvas: canvas,
                wordFontSizeOverrides: wordFontSizeOverrides,
                typographyDirection: typographyDirection
            )

            SlideTextBlockPosition(
                metrics: metrics,
                canvasSize: canvas,
                alignment: configuration.contentAlignment
            ) {
                if animationProfile.hasAnimations || !wordFontSizeOverrides.isEmpty || typographyDirection != nil {
                    SlideTransitionTextContainer(
                        slideID: slideID,
                        text: text,
                        playsTransition: animationProfile.hasTransition,
                        transitionSpeed: animationProfile.transitionSpeed,
                        transitionWordStagger: animationProfile.transitionWordStagger,
                        presentationToken: presentationToken
                    ) { transitionState, displayedText in
                        AnimatedPresentationText(
                            text: displayedText,
                            configuration: configuration,
                            availableSize: metrics.boxSize,
                            fontSize: fontSize,
                            animationProfile: animationProfile,
                            transitionState: transitionState,
                            isAnimating: isAnimating,
                            animationQuality: animationQuality,
                            scalesToFitWidth: configuration.isAdaptiveScalingEnabled,
                            wordFontSizeOverrides: wordFontSizeOverrides,
                            typographyDirection: typographyDirection
                        )
                    }
                } else {
                    ExplicitLinePresentationText(
                        lines: lines,
                        fontSize: fontSize,
                        configuration: configuration,
                        availableSize: metrics.boxSize,
                        scalesToFitWidth: configuration.isAdaptiveScalingEnabled
                    )
                }
            }
        }
    }
}
