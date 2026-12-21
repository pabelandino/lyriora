//
//  TextStyleSlidePreviewNavigator.swift
//  Lyriora
//

import SwiftUI

struct TextStyleSlidePreviewNavigator: View {
    let slides: [LyricSlide]
    let language: LyricLanguage
    @Binding var selectedIndex: Int
    var onArtDirectSlide: ((Int, LyricMotionMood, Bool) -> Void)? = nil
    @Binding var wordColorsEnabled: Bool

    @State private var wandSlideIndex: Int?

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: 12) {
                stepButton(systemImage: "chevron.left", enabled: selectedIndex > 0) {
                    selectedIndex = max(0, selectedIndex - 1)
                }

                VStack(spacing: 2) {
                    Text(positionTitle)
                        .font(.subheadline.weight(.semibold))
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)

                    if slides.indices.contains(selectedIndex) {
                        Text(slides[selectedIndex].tag.interfaceName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(minWidth: 120)

                stepButton(systemImage: "chevron.right", enabled: selectedIndex < slides.count - 1) {
                    selectedIndex = min(slides.count - 1, selectedIndex + 1)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Array(slides.enumerated()), id: \.element.id) { index, slide in
                        slideChip(index: index, slide: slide)
                    }
                }
                .padding(.horizontal, 2)
                .padding(.vertical, 2)
            }
        }
        .frame(maxWidth: .infinity)
        .sheet(isPresented: wandPresented) {
            ArtDirectionMoodSheet(
                initialWordColorsEnabled: wordColorsEnabled,
                onChoose: { mood, wordColors in
                    wordColorsEnabled = wordColors
                    directWandSlide(mood)
                },
                onCancel: { wandSlideIndex = nil }
            )
            .presentationDetents([.medium])
        }
    }

    private var positionTitle: String {
        let current = slides.isEmpty ? 0 : selectedIndex + 1
        return L10n.ArtDirection.slidePosition(current: current, total: slides.count)
    }

    private var wandPresented: Binding<Bool> {
        Binding(
            get: { wandSlideIndex != nil },
            set: { if !$0 { wandSlideIndex = nil } }
        )
    }

    private func stepButton(systemImage: String, enabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.body.weight(.semibold))
                .frame(width: 36, height: 36)
                .contentShape(Circle())
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
    }

    private func slideChip(index: Int, slide: LyricSlide) -> some View {
        let isSelected = index == selectedIndex
        return ZStack(alignment: .topTrailing) {
            Button {
                selectedIndex = index
            } label: {
                lyricPreview(slide)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .strokeBorder(
                                isSelected ? Color.accentColor : Color.primary.opacity(0.12),
                                lineWidth: isSelected ? 2 : 1
                            )
                    }
            }
            .buttonStyle(.plain)
            .accessibilityLabel(L10n.ArtDirection.slidePosition(current: index + 1, total: slides.count))

            if onArtDirectSlide != nil {
                Button {
                    selectedIndex = index
                    wandSlideIndex = index
                } label: {
                    Image(systemName: "wand.and.rays")
                        .font(.system(size: 9, weight: .bold))
                        .frame(width: 18, height: 18)
                        .background(.ultraThinMaterial, in: Circle())
                }
                .buttonStyle(.plain)
                .padding(3)
                .help(L10n.ArtDirection.redesignSlideHelp)
                .accessibilityLabel(L10n.ArtDirection.redesignSlide(number: index + 1))
            }
        }
    }

    private func lyricPreview(_ slide: LyricSlide) -> some View {
        Text(SlideTextMarkup.displayText(for: slide.text))
            .font(.system(size: 8, weight: .bold))
            .foregroundStyle(.white)
            .multilineTextAlignment(.center)
            .lineLimit(3)
            .minimumScaleFactor(0.65)
            .frame(width: 84, height: 46)
            .padding(.horizontal, 6)
            .padding(.vertical, 4)
            .background(Color.black.opacity(0.88), in: RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func directWandSlide(_ mood: LyricMotionMood) {
        guard let index = wandSlideIndex else { return }
        wandSlideIndex = nil
        onArtDirectSlide?(index, mood, wordColorsEnabled)
    }
}
