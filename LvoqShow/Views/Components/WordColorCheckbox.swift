//
//  WordColorCheckbox.swift
//  LvoqShow
//

import SwiftUI

/// Checkbox used in the mood sheet and above Theme. A switch would read as a setting, not a choice.
struct WordColorCheckbox: View {
    @Binding var isOn: Bool

    var body: some View {
        Button {
            isOn.toggle()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: isOn ? "checkmark.square.fill" : "square")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(isOn ? Color.accentColor : Color.secondary)
                Text(L10n.ArtDirection.wordColors)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(L10n.ArtDirection.wordColors)
        .accessibilityAddTraits(isOn ? .isSelected : [])
        .accessibilityValue(isOn ? L10n.ArtDirection.wordColorsOn : L10n.ArtDirection.wordColorsOff)
    }
}
