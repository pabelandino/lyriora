//
//  MediaLibraryLayout.swift
//  LvoqShow
//

import SwiftUI

enum MediaLibraryLayout {
    static let expandedColumnCount = 7
    static let expandedCellSpacing: CGFloat = 8
    static let expandedThumbnailHeight: CGFloat = 76
    static let expandedGridMaxThumbnailHeight: CGFloat = 118
    static let expandedGridThumbnailCornerRadius: CGFloat = 10
    static let expandedGridHorizontalPadding: CGFloat = 24

    /// Wide enough for seven media tiles per row without going full screen.
    static let expandedPanelWidth: CGFloat = 760

    /// Quick, slightly bouncy spring for expand and collapse.
    static let expandAnimation: Animation = .spring(response: 0.30, dampingFraction: 0.58)

    /// Scales from/to the section anchor so the panel appears to pop out and sink back.
    static var overlayPopTransition: AnyTransition {
        .asymmetric(
            insertion: .scale(scale: 0.14, anchor: .topLeading).combined(with: .opacity),
            removal: .scale(scale: 0.14, anchor: .topLeading).combined(with: .opacity)
        )
    }

    static var overlayScrimTransition: AnyTransition {
        .opacity
    }

    static func expandedOverlayHeight(compact: Bool) -> CGFloat {
        compact ? 420 : 520
    }

    static var expandedGridColumns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(minimum: 72, maximum: 104), spacing: expandedCellSpacing),
            count: expandedColumnCount
        )
    }

    static func estimatedGridColumnWidth(
        panelWidth: CGFloat = expandedPanelWidth,
        columnCount: Int = expandedColumnCount,
        spacing: CGFloat = expandedCellSpacing
    ) -> CGFloat {
        let innerWidth = panelWidth - (expandedGridHorizontalPadding * 2)
        let totalSpacing = spacing * CGFloat(max(columnCount - 1, 0))
        return max(64, (innerWidth - totalSpacing) / CGFloat(columnCount))
    }

    static func expandedThumbnailSize(aspectRatio: CGFloat) -> CGSize {
        let columnWidth = estimatedGridColumnWidth()
        var width = columnWidth
        var height = width / max(aspectRatio, 0.05)
        if height > expandedGridMaxThumbnailHeight {
            height = expandedGridMaxThumbnailHeight
            width = height * aspectRatio
        }
        return CGSize(width: width, height: height)
    }
}

struct MediaLibraryGridToggle: View {
    @Binding var isGridExpanded: Bool
    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    var body: some View {
        Button {
            withAnimation(MediaLibraryLayout.expandAnimation) {
                isGridExpanded.toggle()
            }
        } label: {
            GlassCircleIcon(
                systemName: isGridExpanded
                    ? "arrow.down.right.and.arrow.up.left"
                    : "arrow.up.left.and.arrow.down.right",
                diameter: LibraryPanelMetrics.actionDiameter(compact: workspaceCompactLayout),
                symbolSize: LibraryPanelMetrics.actionSymbolSize(compact: workspaceCompactLayout)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isGridExpanded ? "Collapse grid" : "Expand grid")
        .accessibilityHint("Opens a floating grid with more items per row")
    }
}