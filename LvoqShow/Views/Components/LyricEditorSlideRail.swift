//
//  LyricEditorSlideRail.swift
//  Lyriora
//

import SwiftUI

/// Vertical slide index for the lyric editor. Each row stays fully visible,
/// so a long song is scanned by scrolling this column instead of a clipped strip.
struct LyricEditorSlideRail: View {
    let slides: [LyricSlide]
    let styleProfile: LyricStyleProfile
    let language: LyricLanguage
    let defaultBackgroundSettings: DefaultBackgroundSettings
    var revealedSlideID: UUID?
    /// When false, the rows join a parent scroll instead of scrolling on their own.
    var scrollsIndependently: Bool = true
    var onSelect: (LyricSlide) -> Void = { _ in }

    private var marksCustomStyle: Bool {
        let customCount = slides.filter { $0.style != nil }.count
        return customCount > 0 && customCount < slides.count
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header

            if slides.isEmpty {
                emptyState
            } else if scrollsIndependently {
                ScrollView {
                    rows
                }
            } else {
                rows
            }
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: scrollsIndependently ? .infinity : nil,
            alignment: .topLeading
        )
        .background(Color.primary.opacity(0.035))
    }

    private var header: some View {
        HStack(spacing: 8) {
            Text(L10n.LyricEditor.slides)
                .font(.subheadline.weight(.semibold))

            Text(slides.count, format: .number)
                .font(.caption.weight(.semibold).monospacedDigit())
                .foregroundStyle(.secondary)
                .padding(.horizontal, 7)
                .padding(.vertical, 2)
                .background(Color.primary.opacity(0.06), in: Capsule())

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }

    private var emptyState: some View {
        Text(L10n.LyricEditor.slidesEmpty)
            .font(.callout)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, maxHeight: scrollsIndependently ? .infinity : nil, alignment: .topLeading)
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
    }

    private var rows: some View {
        LazyVStack(spacing: 6) {
            ForEach(slides) { slide in
                Button {
                    onSelect(slide)
                } label: {
                    LyricEditorSlideRow(
                        slide: slide,
                        style: styleProfile.resolvedStyle(for: slide),
                        language: language,
                        defaultBackgroundSettings: defaultBackgroundSettings,
                        marksCustomStyle: marksCustomStyle,
                        isRevealed: revealedSlideID == slide.id
                    )
                }
                .buttonStyle(.plain)
                .accessibilityHint(L10n.LyricEditor.revealSlideHelp)
            }
        }
        .padding(.horizontal, 12)
        .padding(.bottom, 12)
        .id(refreshID)
    }

    private var refreshID: String {
        let style = styleProfile.defaultStyle
        return slides.map(\.id.uuidString).joined(separator: "-")
            + "|\(slides.count)|\(style.maxLinesPerSlide)|\(style.lineSpacing)|\(style.maxFontSize)"
    }
}

private struct LyricEditorSlideRow: View {
    let slide: LyricSlide
    let style: SlideTextStyle
    let language: LyricLanguage
    let defaultBackgroundSettings: DefaultBackgroundSettings
    let marksCustomStyle: Bool
    let isRevealed: Bool

    @State private var isHovering = false

    private var excerpt: String {
        let text = SlideTextMarkup.displayText(for: slide.text)
            .replacingOccurrences(of: "\n", with: " ")
        return text.isEmpty ? L10n.LyricEditor.emptySlide : text
    }

    var body: some View {
        HStack(alignment: .center, spacing: 10) {
            Text(slide.order + 1, format: .number)
                .font(.caption.weight(.semibold).monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 22, alignment: .trailing)

            thumbnail

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(slide.tag.localizedName(for: language))
                        .font(.caption.weight(.bold))
                        .lineLimit(1)

                    if marksCustomStyle, slide.style != nil {
                        Text(L10n.LyricEditor.customSlide)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.green)
                            .lineLimit(1)
                    }
                }

                Text(excerpt)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(isRevealed ? Color.accentColor.opacity(0.16) : Color.primary.opacity(isHovering ? 0.08 : 0.04))
        }
        .overlay {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(isRevealed ? Color.accentColor.opacity(0.85) : .clear, lineWidth: 1.5)
        }
        .animation(.easeOut(duration: 0.25), value: isRevealed)
        .contentShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .onHover { isHovering = $0 }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(
            L10n.LyricEditor.slideAccessibility(
                number: slide.order + 1,
                section: slide.tag.localizedName(for: language),
                excerpt: excerpt
            )
        )
        .accessibilityAddTraits(.isButton)
    }

    private var thumbnail: some View {
        ZStack {
            PresentationBackgroundLayer(
                background: nil,
                defaultBackgroundSettings: defaultBackgroundSettings,
                blurDefaultBackground: false
            )

            EditorAdaptivePresentationText(
                text: slide.text,
                configuration: style.presentationConfiguration(isPreview: true),
                containerSize: CGSize(width: 72, height: 40),
                sizing: .scaledApproximation
            )
        }
        .frame(width: 72, height: 40)
        .clipShape(RoundedRectangle(cornerRadius: 6, style: .continuous))
        .accessibilityHidden(true)
    }
}
