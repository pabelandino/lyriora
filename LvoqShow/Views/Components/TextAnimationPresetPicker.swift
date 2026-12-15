//
//  TextAnimationPresetPicker.swift
//  LvoqShow
//

import SwiftUI

/// Applies a whole-slide animation style without touching the text frame.
struct TextAnimationPresetPicker: View {
    @Binding var animationProfile: SlideAnimationProfile
    var onApplied: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Animation styles")
                .font(.subheadline.weight(.semibold))

            Text("Sets the enter motion and the continuous effect for this scope. The text frame stays where you placed it.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(TextAnimationStylePreset.all) { preset in
                        presetButton(preset)
                    }
                }
                .padding(.vertical, 2)
            }
        }
    }

    private func presetButton(_ preset: TextAnimationStylePreset) -> some View {
        let isSelected = preset.matchesKinds(of: animationProfile)
        return Button {
            apply(preset)
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                Label(preset.localizedName, systemImage: preset.systemImage)
                    .font(.caption.weight(.semibold))
                    .lineLimit(1)
                Text(preset.localizedSubtitle)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }
            .frame(width: 168, alignment: .leading)
            .padding(10)
            .foregroundStyle(isSelected ? Color.accentColor : Color.primary)
            .background(
                isSelected ? Color.accentColor.opacity(0.14) : Color.primary.opacity(0.05),
                in: RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .strokeBorder(
                        isSelected ? Color.accentColor.opacity(0.5) : Color.primary.opacity(0.08),
                        lineWidth: 1
                    )
            }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? AccessibilityTraits.isSelected : [])
    }

    private func apply(_ preset: TextAnimationStylePreset) {
        var updated = animationProfile
        let source = preset.profile
        updated.transitionKind = source.transitionKind
        updated.transitionIntensity = source.transitionIntensity
        updated.transitionSpeed = source.transitionSpeed
        updated.transitionWordStagger = source.transitionWordStagger
        updated.transitionAssignments = []
        updated.effectFallback = source.effectFallback
        updated.effectIntensity = source.effectIntensity
        updated.effectSpeed = source.effectSpeed
        updated.effectAssignments = []
        animationProfile = updated
        onApplied()
    }
}
