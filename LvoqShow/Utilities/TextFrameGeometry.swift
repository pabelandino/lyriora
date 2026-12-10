//
//  TextFrameGeometry.swift
//  LvoqShow
//

import CoreGraphics
import SwiftUI

/// Placement, measurement, and snapping for the text block on a slide canvas.
enum TextFrameGeometry {
    struct Metrics: Equatable, Sendable {
        var fontSize: CGFloat
        var wrapWidth: CGFloat
        var boxSize: CGSize
        var center: CGPoint
        var contentRect: CGRect

        var boxRect: CGRect {
            CGRect(
                x: center.x - boxSize.width / 2,
                y: center.y - boxSize.height / 2,
                width: boxSize.width,
                height: boxSize.height
            )
        }
    }

    struct Guide: Equatable, Identifiable, Sendable {
        enum Orientation: Equatable, Sendable {
            case vertical
            case horizontal
        }

        var orientation: Orientation
        var position: CGFloat

        var id: String {
            switch orientation {
            case .vertical:
                "v-\(Int(position.rounded()))"
            case .horizontal:
                "h-\(Int(position.rounded()))"
            }
        }
    }

    enum Handle: String, CaseIterable, Identifiable, Sendable {
        case topLeading
        case top
        case topTrailing
        case leading
        case trailing
        case bottomLeading
        case bottom
        case bottomTrailing

        var id: String { rawValue }

        var resizeMode: ResizeMode {
            switch self {
            case .leading, .trailing:
                .horizontal
            case .top, .bottom:
                .vertical
            case .topLeading, .topTrailing, .bottomLeading, .bottomTrailing:
                .uniform
            }
        }

        var accessibilityName: String {
            switch self {
            case .topLeading: "Resize from top left"
            case .top: "Resize from top"
            case .topTrailing: "Resize from top right"
            case .leading: "Resize from left"
            case .trailing: "Resize from right"
            case .bottomLeading: "Resize from bottom left"
            case .bottom: "Resize from bottom"
            case .bottomTrailing: "Resize from bottom right"
            }
        }

        func point(in rect: CGRect) -> CGPoint {
            switch self {
            case .topLeading: CGPoint(x: rect.minX, y: rect.minY)
            case .top: CGPoint(x: rect.midX, y: rect.minY)
            case .topTrailing: CGPoint(x: rect.maxX, y: rect.minY)
            case .leading: CGPoint(x: rect.minX, y: rect.midY)
            case .trailing: CGPoint(x: rect.maxX, y: rect.midY)
            case .bottomLeading: CGPoint(x: rect.minX, y: rect.maxY)
            case .bottom: CGPoint(x: rect.midX, y: rect.maxY)
            case .bottomTrailing: CGPoint(x: rect.maxX, y: rect.maxY)
            }
        }

        func anchor(in rect: CGRect) -> CGPoint {
            switch self {
            case .topLeading: CGPoint(x: rect.maxX, y: rect.maxY)
            case .top: CGPoint(x: rect.midX, y: rect.maxY)
            case .topTrailing: CGPoint(x: rect.minX, y: rect.maxY)
            case .leading: CGPoint(x: rect.maxX, y: rect.midY)
            case .trailing: CGPoint(x: rect.minX, y: rect.midY)
            case .bottomLeading: CGPoint(x: rect.maxX, y: rect.minY)
            case .bottom: CGPoint(x: rect.midX, y: rect.minY)
            case .bottomTrailing: CGPoint(x: rect.minX, y: rect.minY)
            }
        }
    }

    enum ResizeMode: Sendable {
        case uniform
        case vertical
        case horizontal
    }

    struct ResizeDraft: Equatable, Sendable {
        var fontSize: CGFloat
        var center: CGPoint
        var widthRatio: Double?
        var boxSize: CGSize
        var guides: [Guide]
    }

    static let minimumFontSize: CGFloat = 8
    static let maximumFontSize: CGFloat = 240

    static func fittingSize(
        canvas: CGSize,
        textFrame: SlideTextFrame,
        horizontalPaddingRatio: CGFloat,
        verticalPaddingRatio: CGFloat
    ) -> CGSize {
        let content = contentRect(
            canvas: canvas,
            horizontalPaddingRatio: horizontalPaddingRatio,
            verticalPaddingRatio: verticalPaddingRatio
        )
        let wrap = wrapWidth(
            canvas: canvas,
            textFrame: textFrame,
            horizontalPaddingRatio: horizontalPaddingRatio
        )
        return CGSize(width: max(wrap, 1), height: max(content.height, 1))
    }

    static func contentRect(
        canvas: CGSize,
        horizontalPaddingRatio: CGFloat,
        verticalPaddingRatio: CGFloat
    ) -> CGRect {
        let insetX = canvas.width * horizontalPaddingRatio
        let insetY = canvas.height * verticalPaddingRatio
        return CGRect(
            x: insetX,
            y: insetY,
            width: max(canvas.width - (insetX * 2), 1),
            height: max(canvas.height - (insetY * 2), 1)
        )
    }

    static func wrapWidth(
        canvas: CGSize,
        textFrame: SlideTextFrame,
        horizontalPaddingRatio: CGFloat
    ) -> CGFloat {
        if let widthRatio = textFrame.widthRatio {
            return min(max(canvas.width * CGFloat(widthRatio), 48), canvas.width)
        }
        let inset = canvas.width * horizontalPaddingRatio
        return max(canvas.width - (inset * 2), 1)
    }

    static func metrics(
        text: String,
        fontSize: CGFloat,
        configuration: PresentationTextConfiguration,
        canvas: CGSize,
        wordFontSizeOverrides: [WordFontSizeOverride] = []
    ) -> Metrics {
        let content = contentRect(
            canvas: canvas,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio,
            verticalPaddingRatio: configuration.verticalPaddingRatio
        )
        let wrap = wrapWidth(
            canvas: canvas,
            textFrame: configuration.textFrame,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio
        )
        let measured = measuredBlockSize(
            text: text,
            fontSize: fontSize,
            configuration: configuration,
            maxWidth: max(wrap, 1),
            wordFontSizeOverrides: wordFontSizeOverrides
        )
        let box = boxSize(measured: measured, textFrame: configuration.textFrame, wrapWidth: wrap)
        let resolvedCenter = resolvedCenter(
            textFrame: configuration.textFrame,
            boxSize: box,
            canvas: canvas,
            horizontalAlignment: configuration.horizontalAlignment,
            verticalAlignment: configuration.verticalAlignment,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio,
            verticalPaddingRatio: configuration.verticalPaddingRatio
        )
        return Metrics(
            fontSize: fontSize,
            wrapWidth: wrap,
            boxSize: box,
            center: resolvedCenter,
            contentRect: content
        )
    }

    static func automaticCenter(
        blockSize: CGSize,
        canvas: CGSize,
        horizontalAlignment: PresentationTextHorizontalAlignment,
        verticalAlignment: PresentationTextVerticalAlignment,
        horizontalPaddingRatio: CGFloat,
        verticalPaddingRatio: CGFloat
    ) -> CGPoint {
        let content = contentRect(
            canvas: canvas,
            horizontalPaddingRatio: horizontalPaddingRatio,
            verticalPaddingRatio: verticalPaddingRatio
        )
        let x: CGFloat = switch horizontalAlignment {
        case .leading: content.minX + blockSize.width / 2
        case .center: content.midX
        case .trailing: content.maxX - blockSize.width / 2
        }
        let y: CGFloat = switch verticalAlignment {
        case .top: content.minY + blockSize.height / 2
        case .center: content.midY
        case .bottom: content.maxY - blockSize.height / 2
        }
        return clampedCenter(CGPoint(x: x, y: y), size: blockSize, canvas: canvas)
    }

    static func clampedCenter(_ center: CGPoint, size: CGSize, canvas: CGSize) -> CGPoint {
        let visible: CGFloat = 32
        let halfW = size.width / 2
        let halfH = size.height / 2
        let minX = visible - halfW
        let maxX = canvas.width - visible + halfW
        let minY = visible - halfH
        let maxY = canvas.height - visible + halfH
        let x = minX <= maxX ? min(max(center.x, minX), maxX) : canvas.width / 2
        let y = minY <= maxY ? min(max(center.y, minY), maxY) : canvas.height / 2
        return CGPoint(x: x, y: y)
    }

    static func center(anchoredAt anchor: CGPoint, handle: Handle, size: CGSize) -> CGPoint {
        let halfW = size.width / 2
        let halfH = size.height / 2
        switch handle {
        case .topLeading:
            return CGPoint(x: anchor.x - halfW, y: anchor.y - halfH)
        case .top:
            return CGPoint(x: anchor.x, y: anchor.y - halfH)
        case .topTrailing:
            return CGPoint(x: anchor.x + halfW, y: anchor.y - halfH)
        case .leading:
            return CGPoint(x: anchor.x - halfW, y: anchor.y)
        case .trailing:
            return CGPoint(x: anchor.x + halfW, y: anchor.y)
        case .bottomLeading:
            return CGPoint(x: anchor.x - halfW, y: anchor.y + halfH)
        case .bottom:
            return CGPoint(x: anchor.x, y: anchor.y + halfH)
        case .bottomTrailing:
            return CGPoint(x: anchor.x + halfW, y: anchor.y + halfH)
        }
    }

    static func movedCenter(
        origin: CGPoint,
        translation: CGSize,
        size: CGSize,
        canvas: CGSize,
        contentRect: CGRect,
        threshold: CGFloat
    ) -> (center: CGPoint, guides: [Guide]) {
        let proposed = CGPoint(x: origin.x + translation.width, y: origin.y + translation.height)
        return snap(center: proposed, size: size, canvas: canvas, contentRect: contentRect, threshold: threshold)
    }

    static func snap(
        center: CGPoint,
        size: CGSize,
        canvas: CGSize,
        contentRect: CGRect,
        threshold: CGFloat
    ) -> (center: CGPoint, guides: [Guide]) {
        let halfW = size.width / 2
        let halfH = size.height / 2
        let canvasMidX = canvas.width / 2
        let canvasMidY = canvas.height / 2
        let xCandidates = [
            SnapCandidate(delta: canvasMidX - center.x, guide: canvasMidX, priority: 0),
            SnapCandidate(delta: contentRect.midX - center.x, guide: contentRect.midX, priority: 0),
            SnapCandidate(delta: contentRect.minX - (center.x - halfW), guide: contentRect.minX, priority: 2),
            SnapCandidate(delta: contentRect.maxX - (center.x + halfW), guide: contentRect.maxX, priority: 2),
            SnapCandidate(delta: canvasMidX - (center.x - halfW), guide: canvasMidX, priority: 1),
            SnapCandidate(delta: canvasMidX - (center.x + halfW), guide: canvasMidX, priority: 1),
            SnapCandidate(delta: -(center.x - halfW), guide: 0, priority: 2),
            SnapCandidate(delta: canvas.width - (center.x + halfW), guide: canvas.width, priority: 2)
        ]
        let yCandidates = [
            SnapCandidate(delta: canvasMidY - center.y, guide: canvasMidY, priority: 0),
            SnapCandidate(delta: contentRect.midY - center.y, guide: contentRect.midY, priority: 0),
            SnapCandidate(delta: contentRect.minY - (center.y - halfH), guide: contentRect.minY, priority: 2),
            SnapCandidate(delta: contentRect.maxY - (center.y + halfH), guide: contentRect.maxY, priority: 2),
            SnapCandidate(delta: canvasMidY - (center.y - halfH), guide: canvasMidY, priority: 1),
            SnapCandidate(delta: canvasMidY - (center.y + halfH), guide: canvasMidY, priority: 1),
            SnapCandidate(delta: -(center.y - halfH), guide: 0, priority: 2),
            SnapCandidate(delta: canvas.height - (center.y + halfH), guide: canvas.height, priority: 2)
        ]

        var resolved = center
        var guides: [Guide] = []
        if let snapX = bestSnap(in: xCandidates, threshold: threshold) {
            resolved.x += snapX.delta
            guides.append(Guide(orientation: .vertical, position: snapX.guide))
        }
        if let snapY = bestSnap(in: yCandidates, threshold: threshold) {
            resolved.y += snapY.delta
            guides.append(Guide(orientation: .horizontal, position: snapY.guide))
        }

        let clamped = clampedCenter(resolved, size: size, canvas: canvas)
        if abs(clamped.x - resolved.x) > 0.5 {
            guides.removeAll { $0.orientation == .vertical }
        }
        if abs(clamped.y - resolved.y) > 0.5 {
            guides.removeAll { $0.orientation == .horizontal }
        }
        return (clamped, deduplicated(guides))
    }

    static func resizeDraft(
        text: String,
        configuration: PresentationTextConfiguration,
        canvas: CGSize,
        startFontSize: CGFloat,
        startWidthRatio: Double?,
        startRect: CGRect,
        handle: Handle,
        translation: CGSize,
        wordFontSizeOverrides: [WordFontSizeOverride] = [],
        snapThreshold: CGFloat
    ) -> ResizeDraft {
        let anchor = handle.anchor(in: startRect)
        let startPoint = handle.point(in: startRect)
        let pointer = CGPoint(x: startPoint.x + translation.width, y: startPoint.y + translation.height)
        var fontSize = startFontSize
        var widthRatio = startWidthRatio

        switch handle.resizeMode {
        case .uniform:
            let startDistance = max(hypot(startPoint.x - anchor.x, startPoint.y - anchor.y), 1)
            let nextDistance = max(hypot(pointer.x - anchor.x, pointer.y - anchor.y), 1)
            let scale = min(max(nextDistance / startDistance, 0.25), 4)
            fontSize = clampedFontSize(startFontSize * scale)
            if let startWidthRatio {
                widthRatio = SlideTextFrame.clampedWidthRatio(startWidthRatio * Double(scale))
            }
        case .vertical:
            let nextHeight = max(abs(pointer.y - anchor.y), 12)
            let scale = min(max(nextHeight / max(startRect.height, 1), 0.25), 4)
            fontSize = clampedFontSize(startFontSize * scale)
        case .horizontal:
            let nextWidth = max(abs(pointer.x - anchor.x), 48)
            widthRatio = SlideTextFrame.clampedWidthRatio(Double(nextWidth / max(canvas.width, 1)))
        }

        let paddedWrap = wrapWidth(
            canvas: canvas,
            textFrame: SlideTextFrame.automatic,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio
        )
        let measured = measuredBlockSize(
            text: text,
            fontSize: fontSize,
            configuration: configuration,
            maxWidth: max(canvas.width - 8, 1),
            wordFontSizeOverrides: wordFontSizeOverrides
        )
        if widthRatio == nil, measured.width > paddedWrap + 1 {
            widthRatio = SlideTextFrame.clampedWidthRatio(Double(measured.width / max(canvas.width, 1)))
        }

        var frame = configuration.textFrame
        frame.widthRatio = widthRatio
        frame.isCustomPlacement = true
        let wrap = wrapWidth(
            canvas: canvas,
            textFrame: frame,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio
        )
        let box = boxSize(measured: measured, textFrame: frame, wrapWidth: wrap)
        let anchored = center(anchoredAt: anchor, handle: handle, size: box)
        let content = contentRect(
            canvas: canvas,
            horizontalPaddingRatio: configuration.horizontalPaddingRatio,
            verticalPaddingRatio: configuration.verticalPaddingRatio
        )
        let snapped = snap(
            center: anchored,
            size: box,
            canvas: canvas,
            contentRect: content,
            threshold: snapThreshold
        )
        return ResizeDraft(
            fontSize: fontSize,
            center: snapped.center,
            widthRatio: widthRatio,
            boxSize: box,
            guides: snapped.guides
        )
    }

    static func feedbackLabel(center: CGPoint, canvas: CGSize) -> String {
        guard canvas.width > 0, canvas.height > 0 else { return "Centered" }
        let centeredX = abs(center.x - canvas.width / 2) < 0.75
        let centeredY = abs(center.y - canvas.height / 2) < 0.75
        if centeredX && centeredY {
            return "Centered"
        }
        let x = Int((center.x / canvas.width * 100).rounded())
        let y = Int((center.y / canvas.height * 100).rounded())
        if centeredX { return "Center X · Y \(y)%" }
        if centeredY { return "X \(x)% · Center Y" }
        return "X \(x)% · Y \(y)%"
    }

    static func resizeFeedback(fontSize: CGFloat, boxSize: CGSize) -> String {
        "\(Int(fontSize.rounded())) pt · \(Int(boxSize.width.rounded()))×\(Int(boxSize.height.rounded()))"
    }

    static func measuredBlockSize(
        text: String,
        fontSize: CGFloat,
        configuration: PresentationTextConfiguration,
        maxWidth: CGFloat,
        wordFontSizeOverrides: [WordFontSizeOverride] = []
    ) -> CGSize {
        let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: text))
        let wordSpacing = fontSize * 0.22
        var maxLineWidth: CGFloat = 0
        var height: CGFloat = 0

        if parsed.lines.isEmpty {
            return CGSize(width: 48, height: 24)
        }

        for (lineIndex, line) in parsed.lines.enumerated() {
            let lineHeight: CGFloat
            let lineWidth: CGFloat
            if line.isEmpty {
                let placeholder = PresentationTextMeasurer.measureSingleLine(
                    " ",
                    fontSize: fontSize,
                    configuration: configuration
                )
                lineWidth = placeholder.width
                lineHeight = placeholder.height
            } else {
                var width: CGFloat = 0
                var tallest: CGFloat = 0
                for (wordIndex, word) in line.enumerated() {
                    let wordFont = WordFontSizeResolver.fontSize(
                        for: lineIndex,
                        word: wordIndex,
                        base: fontSize,
                        overrides: wordFontSizeOverrides
                    )
                    let wordSize = PresentationTextMeasurer.measureSingleLine(
                        word,
                        fontSize: wordFont,
                        configuration: configuration
                    )
                    if wordIndex > 0 {
                        width += wordSpacing
                    }
                    width += wordSize.width
                    tallest = max(tallest, wordSize.height)
                }
                lineWidth = width
                lineHeight = tallest
            }

            maxLineWidth = max(maxLineWidth, min(lineWidth, max(maxWidth, 1)))
            height += max(lineHeight, 1)
            if lineIndex < parsed.lines.count - 1 {
                height += configuration.lineSpacing
            }
        }

        return CGSize(width: max(ceil(maxLineWidth), 1), height: max(ceil(height), 1))
    }

    private struct SnapCandidate {
        var delta: CGFloat
        var guide: CGFloat
        var priority: Int
    }

    private static func bestSnap(in candidates: [SnapCandidate], threshold: CGFloat) -> SnapCandidate? {
        candidates
            .filter { abs($0.delta) <= threshold }
            .min { lhs, rhs in
                if abs(lhs.delta) == abs(rhs.delta) {
                    return lhs.priority < rhs.priority
                }
                return abs(lhs.delta) < abs(rhs.delta)
            }
    }

    private static func deduplicated(_ guides: [Guide]) -> [Guide] {
        var seen = Set<String>()
        return guides.filter { guide in
            seen.insert(guide.id).inserted
        }
    }

    private static func resolvedCenter(
        textFrame: SlideTextFrame,
        boxSize: CGSize,
        canvas: CGSize,
        horizontalAlignment: PresentationTextHorizontalAlignment,
        verticalAlignment: PresentationTextVerticalAlignment,
        horizontalPaddingRatio: CGFloat,
        verticalPaddingRatio: CGFloat
    ) -> CGPoint {
        let proposed: CGPoint
        if textFrame.isCustomPlacement {
            proposed = CGPoint(x: textFrame.centerX * canvas.width, y: textFrame.centerY * canvas.height)
        } else {
            proposed = automaticCenter(
                blockSize: boxSize,
                canvas: canvas,
                horizontalAlignment: horizontalAlignment,
                verticalAlignment: verticalAlignment,
                horizontalPaddingRatio: horizontalPaddingRatio,
                verticalPaddingRatio: verticalPaddingRatio
            )
        }
        return clampedCenter(proposed, size: boxSize, canvas: canvas)
    }

    private static func boxSize(measured: CGSize, textFrame: SlideTextFrame, wrapWidth: CGFloat) -> CGSize {
        let width = textFrame.widthRatio == nil ? measured.width : wrapWidth
        return CGSize(width: max(width, 1), height: max(measured.height, 1))
    }

    private static func clampedFontSize(_ fontSize: CGFloat) -> CGFloat {
        min(max(fontSize, minimumFontSize), maximumFontSize)
    }
}
