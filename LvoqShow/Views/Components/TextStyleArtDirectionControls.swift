//
//  TextStyleArtDirectionControls.swift
//  LvoqShow
//

import SwiftUI

/// Magnifier replays the generated direction. The wand asks movida or lenta, then designs every slide.
struct TextStyleArtDirectionControls: View {
    var caption: String?
    @Binding var wordColorsEnabled: Bool
    var onInspect: () -> Void
    var onGenerate: (LyricMotionMood, Bool) -> Void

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
        .sheet(isPresented: $asksMood) {
            ArtDirectionMoodSheet(
                initialWordColorsEnabled: wordColorsEnabled,
                onChoose: { mood, wordColors in
                    asksMood = false
                    onGenerate(mood, wordColors)
                },
                onCancel: { asksMood = false }
            )
            .presentationDetents([.medium])
        }
    }
}
