//
//  EditorAdaptivePresentationText.swift
//  Lyriora
//

import SwiftUI

enum EditorPreviewSizing {
    /// Renders at the configured point size.
    case exact
    /// Scales typography to approximate on-screen output inside a small preview container.
    case scaledApproximation
}

/// Renders adaptive presentation text for editor previews using an explicit container size.
/// Avoids `GeometryReader`, which collapses width when nested inside glass/sticky layouts.
struct EditorAdaptivePresentationText: View {
    let text: String
    let configuration: PresentationTextConfiguration
    let containerSize: CGSize
    var sizing: EditorPreviewSizing = .scaledApproximation

    private var displayText: String {
        SlideTextMarkup.displayText(for: text)
    }

    private var lines: [String] {
        PresentationTextMeasurer.explicitLines(from: displayText)
    }

    private var resolvedConfiguration: PresentationTextConfiguration {
        switch sizing {
        case .exact:
            configuration
        case .scaledApproximation:
            configuration.scaledApproximation(for: containerSize)
        }
    }

    var body: some View {
        let activeConfiguration = resolvedConfiguration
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
                    text: displayText,
                    in: fittingSize,
                    configuration: activeConfiguration
                )
            case .scaledApproximation:
                return PresentationTextMeasurer.fittingFontSize(
                    text: displayText,
                    in: fittingSize,
                    configuration: activeConfiguration
                )
            }
        }()
        let metrics = TextFrameGeometry.metrics(
            text: displayText,
            fontSize: fontSize,
            configuration: activeConfiguration,
            canvas: containerSize
        )

        SlideTextBlockPosition(
            metrics: metrics,
            canvasSize: containerSize,
            alignment: activeConfiguration.contentAlignment
        ) {
            ExplicitLinePresentationText(
                lines: lines,
                fontSize: fontSize,
                configuration: activeConfiguration,
                availableSize: metrics.boxSize,
                scalesToFitWidth: activeConfiguration.isAdaptiveScalingEnabled
            )
        }
        .id("\(fontSize)-\(sizing)-\(containerSize.width)-\(containerSize.height)-\(activeConfiguration.textFrame)")
    }
}

struct ExplicitLinePresentationText: View {
    let lines: [String]
    let fontSize: CGFloat
    let configuration: PresentationTextConfiguration
    let availableSize: CGSize
    var scalesToFitWidth: Bool = false

    private var renderedFontSize: CGFloat {
        guard scalesToFitWidth else { return fontSize }
        let scale = uniformWidthScale(for: fontSize)
        return max(fontSize * scale, configuration.minFontSize)
    }

    var body: some View {
        VStack(spacing: configuration.lineSpacing) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                lineView(line)
            }
        }
        .frame(width: availableSize.width, height: availableSize.height, alignment: configuration.contentAlignment)
        .shadow(
            color: configuration.shadowEnabled
                ? configuration.shadowColor.opacity(configuration.shadowOpacity)
                : .clear,
            radius: configuration.shadowRadius,
            y: configuration.shadowYOffset
        )
    }

    @ViewBuilder
    private func lineView(_ line: String) -> some View {
        Text(line.trimmingCharacters(in: .whitespaces).isEmpty ? " " : line)
            .font(configuration.font(size: renderedFontSize))
            .multilineTextAlignment(configuration.horizontalAlignment.textAlignment)
            .foregroundStyle(configuration.textColor)
            .lineLimit(1)
            .frame(maxWidth: availableSize.width)
    }

    private func uniformWidthScale(for fontSize: CGFloat) -> CGFloat {
        guard availableSize.width > 0 else { return 1 }

        var widest: CGFloat = 0
        for line in lines {
            let content = line.trimmingCharacters(in: .whitespaces).isEmpty ? " " : line
            widest = max(
                widest,
                PresentationTextMeasurer.measureSingleLine(
                    content,
                    fontSize: fontSize,
                    configuration: configuration
                ).width
            )
        }

        guard widest > availableSize.width, widest > 0 else { return 1 }
        return availableSize.width / widest
    }
}

private struct PreviewContainerSizeKey: EnvironmentKey {
    static let defaultValue: CGSize? = nil
}

extension EnvironmentValues {
    var previewContainerSize: CGSize? {
        get { self[PreviewContainerSizeKey.self] }
        set { self[PreviewContainerSizeKey.self] = newValue }
    }
}
