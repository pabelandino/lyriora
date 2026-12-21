//
//  ArtDirectionMoodSheet.swift
//  LvoqShow
//

import SwiftUI

/// Asks for joyful or reflective motion, and whether words should change color.
struct ArtDirectionMoodSheet: View {
    var initialWordColorsEnabled: Bool
    var onChoose: (LyricMotionMood, Bool) -> Void
    var onCancel: () -> Void

    @State private var wordColorsEnabled: Bool

    init(
        initialWordColorsEnabled: Bool,
        onChoose: @escaping (LyricMotionMood, Bool) -> Void,
        onCancel: @escaping () -> Void
    ) {
        self.initialWordColorsEnabled = initialWordColorsEnabled
        self.onChoose = onChoose
        self.onCancel = onCancel
        _wordColorsEnabled = State(initialValue: initialWordColorsEnabled)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(L10n.ArtDirection.moodTitle)
                .font(.headline)

            Text(L10n.ArtDirection.moodMessage)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            WordColorCheckbox(isOn: $wordColorsEnabled)

            VStack(spacing: 8) {
                Button(L10n.ArtDirection.joyful) {
                    onChoose(.upbeat, wordColorsEnabled)
                }
                .buttonStyle(.borderedProminent)

                Button(L10n.ArtDirection.reflective) {
                    onChoose(.slow, wordColorsEnabled)
                }
                .buttonStyle(.bordered)

                Button(L10n.ArtDirection.cancel, role: .cancel, action: onCancel)
                    .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(20)
        .frame(minWidth: 280)
    }
}
