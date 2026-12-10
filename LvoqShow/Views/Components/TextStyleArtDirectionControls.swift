//
//  TextStyleArtDirectionControls.swift
//  LvoqShow
//

import SwiftUI

/// Magnifier replays the generated direction. The wand asks movida or lenta, then designs every slide.
struct TextStyleArtDirectionControls: View {
    var caption: String?
    var onInspect: () -> Void
    var onGenerate: (LyricMotionMood) -> Void

    @State private var asksMood = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Button(action: onInspect) {
                    Label("Inspect automatic direction", systemImage: "magnifyingglass")
                        .font(.caption.weight(.semibold))
                        .labelStyle(.iconOnly)
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial, in: Circle())
                }
                .buttonStyle(.plain)
                .help(L10n.ArtDirection.inspectHelp)

                Button {
                    asksMood = true
                } label: {
                    Label("Art-direct automatically", systemImage: "wand.and.rays")
                        .font(.caption.weight(.semibold))
                        .labelStyle(.iconOnly)
                        .frame(width: 32, height: 32)
                        .background(.ultraThinMaterial, in: Circle())
                }
                .buttonStyle(.plain)
                .help(L10n.ArtDirection.generateHelp)
            }

            if let caption, !caption.isEmpty {
                Text(caption)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.black.opacity(0.55), in: Capsule())
            }
        }
        .confirmationDialog(L10n.ArtDirection.moodTitle, isPresented: $asksMood, titleVisibility: .visible) {
            Button(L10n.ArtDirection.joyful) { onGenerate(.upbeat) }
            Button(L10n.ArtDirection.reflective) { onGenerate(.slow) }
            Button(L10n.ArtDirection.cancel, role: .cancel) {}
        } message: {
            Text(L10n.ArtDirection.moodMessage)
        }
    }
}
