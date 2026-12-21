//
//  TextFrameEditorCanvas.swift
//  LvoqShow
//

import SwiftUI

/// Figma-style selection for the text block in the Text Style preview.
///
/// The gesture edits `SlideTextFrame` only. While it is active the parent freezes
/// enter transitions and pro effects, so motion offsets never fight the drag.
struct TextFrameEditorCanvas<Content: View>: View {
    @Binding var style: SlideTextStyle
    let metrics: TextFrameGeometry.Metrics
    let configuration: PresentationTextConfiguration
    let text: String
    let canvasSize: CGSize
    var chromeScale: CGFloat
    var wordFontSizeOverrides: [WordFontSizeOverride] = []
    var typographyDirection: SlideTypographyDirection? = nil
    var onInteractionChange: (Bool) -> Void = { _ in }
    var onFontMetricsCommitted: () -> Void = {}
    @ViewBuilder var content: () -> Content

    @State private var interaction: Interaction?
    @State private var guides: [TextFrameGeometry.Guide] = []
    @State private var feedback: String?
    @State private var fontChanged = false

    private var screenScale: CGFloat {
        max(chromeScale, 0.05)
    }

    var body: some View {
        SlideTextBlockPosition(
            metrics: metrics,
            canvasSize: canvasSize,
            alignment: configuration.contentAlignment
        ) {
            content()
                .contentShape(Rectangle())
        }
        .overlay { selectionChrome }
        .coordinateSpace(name: "textFrameCanvas")
        .simultaneousGesture(editGesture)
        .accessibilityAction(named: Text("Nudge text up")) {
            nudge(dx: 0, dy: -screen(12))
        }
        .accessibilityAction(named: Text("Nudge text down")) {
            nudge(dx: 0, dy: screen(12))
        }
        .accessibilityAction(named: Text("Nudge text left")) {
            nudge(dx: -screen(12), dy: 0)
        }
        .accessibilityAction(named: Text("Nudge text right")) {
            nudge(dx: screen(12), dy: 0)
        }
    }

    private var selectionChrome: some View {
        let rect = metrics.boxRect
        let active = interaction != nil

        return ZStack {
            ForEach(guides) { guide in
                guideLine(guide)
            }

            Rectangle()
                .fill(selectionColor.opacity(active ? 0.14 : 0.04))
                .overlay {
                    Rectangle()
                        .strokeBorder(selectionColor, lineWidth: screen(active ? 2 : 1.5))
                }
                .frame(width: rect.width, height: rect.height)
                .position(x: rect.midX, y: rect.midY)
                .accessibilityLabel("Text block")
                .accessibilityValue(TextFrameGeometry.feedbackLabel(center: metrics.center, canvas: canvasSize))

            ForEach(TextFrameGeometry.Handle.allCases) { handle in
                handleKnob(handle, isActive: isActive(handle))
                    .position(handle.point(in: rect))
            }

            if let feedback {
                Text(feedback)
                    .font(.system(size: screen(12), weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, screen(8))
                    .padding(.vertical, screen(4))
                    .background(Color.black.opacity(0.78), in: Capsule())
                    .position(badgePosition(for: rect))
                    .accessibilityHidden(true)
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    private var editGesture: some Gesture {
        DragGesture(minimumDistance: 6, coordinateSpace: .named("textFrameCanvas"))
            .onChanged { value in
                let active: Interaction
                if let interaction {
                    active = interaction
                } else {
                    guard let created = beginInteraction(at: value.startLocation) else { return }
                    interaction = created
                    active = created
                    fontChanged = false
                    onInteractionChange(true)
                }
                apply(active, translation: value.translation)
            }
            .onEnded { _ in
                let shouldCommitFont = fontChanged
                interaction = nil
                guides = []
                feedback = nil
                fontChanged = false
                onInteractionChange(false)
                if shouldCommitFont {
                    onFontMetricsCommitted()
                }
            }
    }

    private func beginInteraction(at location: CGPoint) -> Interaction? {
        let rect = metrics.boxRect
        let radius = screen(22)
        let handleHit = TextFrameGeometry.Handle.allCases
            .map { handle -> (TextFrameGeometry.Handle, CGFloat) in
                let point = handle.point(in: rect)
                let distance = hypot(location.x - point.x, location.y - point.y)
                return (handle, distance)
            }
            .filter { $0.1 <= radius }
            .min { $0.1 < $1.1 }

        if let handleHit {
            return .resize(
                handle: handleHit.0,
                startFont: metrics.fontSize,
                startWidthRatio: style.textFrame.widthRatio,
                startRect: rect
            )
        }

        if rect.insetBy(dx: -radius, dy: -radius).contains(location) {
            return .move(origin: metrics.center)
        }
        return nil
    }

    private func apply(_ interaction: Interaction, translation: CGSize) {
        switch interaction {
        case .move(let origin):
            let moved = TextFrameGeometry.movedCenter(
                origin: origin,
                translation: translation,
                size: metrics.boxSize,
                canvas: canvasSize,
                contentRect: metrics.contentRect,
                threshold: screen(6)
            )
            writeFrame(center: moved.center, widthRatio: style.textFrame.widthRatio, fontSize: nil)
            guides = moved.guides
            feedback = TextFrameGeometry.feedbackLabel(center: moved.center, canvas: canvasSize)
        case .resize(let handle, let startFont, let startWidthRatio, let startRect):
            let draft = TextFrameGeometry.resizeDraft(
                text: text,
                configuration: configuration,
                canvas: canvasSize,
                startFontSize: startFont,
                startWidthRatio: startWidthRatio,
                startRect: startRect,
                handle: handle,
                translation: translation,
                wordFontSizeOverrides: wordFontSizeOverrides,
                typographyDirection: typographyDirection,
                snapThreshold: screen(6)
            )
            writeFrame(center: draft.center, widthRatio: draft.widthRatio, fontSize: draft.fontSize)
            guides = draft.guides
            feedback = TextFrameGeometry.resizeFeedback(fontSize: draft.fontSize, boxSize: draft.boxSize)
            if abs(draft.fontSize - startFont) > 0.5 {
                fontChanged = true
            }
        }
    }

    private func writeFrame(center: CGPoint, widthRatio: Double?, fontSize: CGFloat?) {
        guard canvasSize.width > 0, canvasSize.height > 0 else { return }
        var transaction = Transaction()
        transaction.disablesAnimations = true
        withTransaction(transaction) {
            var updated = style
            updated.textFrame.isCustomPlacement = true
            updated.textFrame.centerX = Double(center.x / canvasSize.width)
            updated.textFrame.centerY = Double(center.y / canvasSize.height)
            updated.textFrame.widthRatio = widthRatio
            if let fontSize {
                updated.fontSize = Double(fontSize)
                updated.isAdaptiveScalingEnabled = false
            }
            style = updated
        }
    }

    private func nudge(dx: CGFloat, dy: CGFloat) {
        let proposed = CGPoint(x: metrics.center.x + dx, y: metrics.center.y + dy)
        let center = TextFrameGeometry.clampedCenter(proposed, size: metrics.boxSize, canvas: canvasSize)
        writeFrame(center: center, widthRatio: style.textFrame.widthRatio, fontSize: nil)
    }

    private func guideLine(_ guide: TextFrameGeometry.Guide) -> some View {
        let path = Path { path in
            switch guide.orientation {
            case .vertical:
                path.move(to: CGPoint(x: guide.position, y: 0))
                path.addLine(to: CGPoint(x: guide.position, y: canvasSize.height))
            case .horizontal:
                path.move(to: CGPoint(x: 0, y: guide.position))
                path.addLine(to: CGPoint(x: canvasSize.width, y: guide.position))
            }
        }
        return path
            .stroke(guideColor, style: StrokeStyle(lineWidth: screen(1), dash: [screen(5), screen(4)]))
            .accessibilityHidden(true)
    }

    private func handleKnob(_ handle: TextFrameGeometry.Handle, isActive: Bool) -> some View {
        let side = screen(isActive ? 11 : 9)
        return RoundedRectangle(cornerRadius: screen(1.5), style: .continuous)
            .fill(Color.white)
            .overlay {
                RoundedRectangle(cornerRadius: screen(1.5), style: .continuous)
                    .strokeBorder(selectionColor, lineWidth: screen(1.5))
            }
            .frame(width: side, height: side)
            .shadow(color: .black.opacity(0.25), radius: screen(2), y: screen(1))
            .accessibilityHidden(true)
    }

    private func badgePosition(for rect: CGRect) -> CGPoint {
        let gap = screen(20)
        let above = rect.minY - gap
        if above > screen(14) {
            return CGPoint(x: rect.midX, y: above)
        }
        return CGPoint(x: rect.midX, y: min(rect.maxY + gap, canvasSize.height - screen(14)))
    }

    private func isActive(_ handle: TextFrameGeometry.Handle) -> Bool {
        if case .resize(let active, _, _, _) = interaction {
            return active == handle
        }
        return false
    }

    private func screen(_ points: CGFloat) -> CGFloat {
        points / screenScale
    }

    private var selectionColor: Color {
        Color(red: 0.11, green: 0.56, blue: 0.98)
    }

    private var guideColor: Color {
        Color(red: 0.98, green: 0.25, blue: 0.58)
    }

    private enum Interaction {
        case move(origin: CGPoint)
        case resize(
            handle: TextFrameGeometry.Handle,
            startFont: CGFloat,
            startWidthRatio: Double?,
            startRect: CGRect
        )
    }
}
