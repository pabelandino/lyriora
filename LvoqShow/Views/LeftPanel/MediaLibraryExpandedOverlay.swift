//
//  MediaLibraryExpandedOverlay.swift
//  LvoqShow
//

import SwiftUI

enum MediaSectionKind: String, Hashable, Sendable {
    case images
    case videos
}

struct MediaSectionFramesKey: PreferenceKey {
    static var defaultValue: [MediaSectionKind: CGRect] { [:] }

    static func reduce(value: inout [MediaSectionKind: CGRect], nextValue: () -> [MediaSectionKind: CGRect]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}

struct MediaLibraryExpandedOverlay<Content: View>: View {
    let title: String
    let systemImage: String
    let onClose: () -> Void
    @ViewBuilder var content: () -> Content

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    var body: some View {
        GlassPanel(cornerRadius: 22) {
            VStack(spacing: 10) {
                HStack(spacing: 10) {
                    Image(systemName: systemImage)
                        .font(.system(size: workspaceCompactLayout ? 18 : 22, weight: .semibold))
                        .accessibilityLabel(title)
                    Spacer(minLength: 0)
                    Button(action: onClose) {
                        GlassCircleIcon(
                            systemName: "arrow.down.right.and.arrow.up.left",
                            diameter: LibraryPanelMetrics.actionDiameter(compact: workspaceCompactLayout),
                            symbolSize: LibraryPanelMetrics.actionSymbolSize(compact: workspaceCompactLayout)
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Collapse \(title.lowercased()) grid")
                }
                .padding(.horizontal, 12)
                .padding(.top, 12)

                ScrollView {
                    content()
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                }
                .clippedPanelScrollContent()
            }
        }
        .frame(
            width: MediaLibraryLayout.expandedPanelWidth,
            height: MediaLibraryLayout.expandedOverlayHeight(compact: workspaceCompactLayout)
        )
        .shadow(color: .black.opacity(0.22), radius: 24, y: 12)
    }
}