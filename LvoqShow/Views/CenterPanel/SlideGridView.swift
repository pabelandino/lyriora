//
//  SlideGridView.swift
//  Lyriora
//

import SwiftUI

private enum SlideWorkspaceItem: Identifiable {
    case slide(LyricSlide)
    case media(MediaAsset)

    var id: String {
        switch self {
        case .slide(let slide):
            "slide-\(slide.id.uuidString)"
        case .media(let asset):
            "media-\(asset.id.uuidString)"
        }
    }
}

struct SlideGridView: View {
    @Bindable var viewModel: AppViewModel
    let slides: [LyricSlide]
    let styleProfile: LyricStyleProfile?
    let language: LyricLanguage
    let selectedSlideIndex: Int?
    let presentationState: PresentationState
    let defaultBackgroundSettings: DefaultBackgroundSettings
    var backgroundContentMode: BackgroundContentMode = .fill
    let onSelect: (LyricSlide) -> Void

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    private static let baseThumbnailWidth: CGFloat = 168

    private var thumbnailWidth: CGFloat {
        let base = workspaceCompactLayout ? 120 : Self.baseThumbnailWidth
        let scale = CGFloat(viewModel.settings.slideThumbnailSize)
        return max(110, base * scale)
    }
    private let gridSpacing: CGFloat = 8
    private let horizontalPadding: CGFloat = 16
    private let verticalPadding: CGFloat = 14

    private var workspaceHasTimelineContent: Bool {
        if !slides.isEmpty { return true }
        guard let lyric = viewModel.selectedLyric else { return false }
        return viewModel.workspaceMediaBundle(for: lyric).totalCount > 0
    }

    var body: some View {
        GlassPanel(cornerRadius: 22) {
            ZStack(alignment: .bottomTrailing) {
                VStack(spacing: 0) {
                    slideGridHeader

                    if !workspaceHasTimelineContent {
                        ContentUnavailableView(
                            "No slides",
                            systemImage: "rectangle.on.rectangle.slash",
                            description: Text("Select a lyric from the library to see its slides.")
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        GeometryReader { geometry in
                            ScrollView {
                                workspaceRows(in: geometry.size.width)
                                    .padding(.horizontal, horizontalPadding)
                                    .padding(.vertical, verticalPadding)
                            }
                            .clippedPanelScrollContent()
                        }
                    }
                }

                if !workspaceCompactLayout {
                    slideZoomControl
                        .padding(.horizontal, 12)
                        .padding(.bottom, 14)
                }
            }
        }
    }

    private var slideGridHeader: some View {
        HStack(spacing: 10) {
            Text("Slides")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

            if let lyric = viewModel.selectedLyric {
                let mediaCount = viewModel.workspaceMediaBundle(for: lyric).totalCount
                if mediaCount > 0 {
                    Text("·")
                        .foregroundStyle(.tertiary)
                    Text("\(mediaCount) media")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                }
            }

            Spacer(minLength: 0)

            SimplePlayConnectionIndicator(state: viewModel.simplePlaySyncDisplayState) {
                viewModel.isSimplePlayConnectionInfoPresented = true
            }
        }
        .padding(.horizontal, horizontalPadding)
        .padding(.top, 12)
        .padding(.bottom, 4)
    }

    private var slideZoomControl: some View {
        HStack(spacing: 4) {
            Button {
                stepSlideZoom(by: -0.04)
            } label: {
                Image(systemName: "minus")
                    .font(.caption2.weight(.bold))
            }
            .buttonStyle(.plain)

            Slider(
                value: $viewModel.settings.slideThumbnailSize,
                in: 0.82...1.45,
                step: 0.04
            )
            .frame(width: 84)
            .onChange(of: viewModel.settings.slideThumbnailSize) { _, _ in
                viewModel.saveSettings()
            }

            Button {
                stepSlideZoom(by: 0.04)
            } label: {
                Image(systemName: "plus")
                    .font(.caption2.weight(.bold))
            }
            .buttonStyle(.plain)
        }
        .foregroundStyle(.secondary)
        .padding(.horizontal, 8)
        .padding(.vertical, 5)
        .background(.ultraThinMaterial, in: Capsule())
        .overlay {
            Capsule()
                .strokeBorder(.white.opacity(0.12), lineWidth: 1)
        }
        .accessibilityLabel("Slide zoom")
    }

    private func stepSlideZoom(by delta: Double) {
        let next = min(1.45, max(0.82, viewModel.settings.slideThumbnailSize + delta))
        viewModel.settings.slideThumbnailSize = next
        viewModel.saveSettings()
    }

    private func workspaceTimeline() -> [SlideWorkspaceItem] {
        let sortedSlides = slides.sorted { $0.order < $1.order }
        guard let lyric = viewModel.selectedLyric else {
            return sortedSlides.map { .slide($0) }
        }

        let bundle = viewModel.workspaceMediaBundle(for: lyric)

        var items: [SlideWorkspaceItem] = []
        var seenMedia = Set<UUID>()

        func appendMedia(_ asset: MediaAsset) {
            guard seenMedia.insert(asset.id).inserted else { return }
            items.append(.media(asset))
        }

        for asset in bundle.resolved {
            appendMedia(asset)
        }

        for slide in sortedSlides {
            items.append(.slide(slide))
        }

        return items
    }

    @ViewBuilder
    private func workspaceRows(in totalWidth: CGFloat) -> some View {
        let timeline = workspaceTimeline()
        let availableWidth = max(0, totalWidth - (horizontalPadding * 2))
        let columnCount = Self.columnCount(
            for: availableWidth,
            thumbnailWidth: thumbnailWidth,
            spacing: gridSpacing
        )
        let rows = Self.rowChunks(from: timeline, columnCount: columnCount)

        VStack(spacing: gridSpacing) {
            ForEach(Array(rows.enumerated()), id: \.offset) { _, rowItems in
                HStack(spacing: gridSpacing) {
                    ForEach(rowItems) { item in
                        switch item {
                        case .slide(let slide):
                            Button {
                                onSelect(slide)
                            } label: {
                                SlideThumbnailView(
                                    slide: slide,
                                    style: styleProfile?.resolvedStyle(for: slide),
                                    language: language,
                                    isSelected: slide.index == selectedSlideIndex,
                                    defaultBackgroundSettings: defaultBackgroundSettings,
                                    thumbnailWidth: thumbnailWidth
                                )
                                .frame(width: thumbnailWidth)
                            }
                            .buttonStyle(.plain)
                            .contextMenu {
                                if viewModel.canRestoreImportedSlideBackground,
                                   slide.index == selectedSlideIndex {
                                    Button("Restore imported background") {
                                        viewModel.restoreImportedBackgroundForCurrentSlide()
                                    }
                                }
                            }

                        case .media(let asset):
                            SlideWorkspaceMediaTile(
                                asset: asset,
                                fileURL: viewModel.fileURL(for: asset),
                                thumbnailWidth: thumbnailWidth,
                                isSelected: viewModel.resolvedPresentationBackgroundAsset?.id == asset.id
                            ) {
                                viewModel.selectBackgroundMedia(asset)
                            }
                            .contextMenu {
                                Button("Use in preview") {
                                    viewModel.selectBackgroundMedia(asset)
                                }
                                Button("Save for this slide") {
                                    viewModel.assignBackgroundToSelectedSlide(asset)
                                }
                                Button("Save as song default") {
                                    viewModel.assignDefaultBackgroundToSelectedLyric(asset)
                                }
                            }
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .frame(maxWidth: .infinity)
    }

    private static func columnCount(
        for availableWidth: CGFloat,
        thumbnailWidth: CGFloat,
        spacing: CGFloat
    ) -> Int {
        max(1, Int((availableWidth + spacing) / (thumbnailWidth + spacing)))
    }

    private static func rowChunks<T>(from items: [T], columnCount: Int) -> [[T]] {
        guard !items.isEmpty else { return [] }

        return stride(from: 0, to: items.count, by: columnCount).map { start in
            Array(items[start..<min(start + columnCount, items.count)])
        }
    }
}

private struct SlideThumbnailView: View {
    let slide: LyricSlide
    let style: SlideTextStyle?
    let language: LyricLanguage
    let isSelected: Bool
    let defaultBackgroundSettings: DefaultBackgroundSettings
    var thumbnailWidth: CGFloat = 168

    private let cornerRadius: CGFloat = 14
    private let referenceThumbnailWidth: CGFloat = 168

    private var thumbnailScale: CGFloat {
        thumbnailWidth / referenceThumbnailWidth
    }

    private var textInset: CGFloat {
        max(8, 12 * thumbnailScale)
    }

    private func thumbnailConfiguration(for containerSize: CGSize) -> PresentationTextConfiguration {
        var resolved = style ?? .previewDefault
        RTFLyricBridge.applyLayoutOverrides(from: slide.text, to: &resolved)
        let fitScale = PresentationLayout.scaleToFit(
            contentSize: PresentationLayout.referenceCanvasSize,
            in: containerSize
        )
        let scale = fitScale * thumbnailScale
        resolved.paddingRatio = max(resolved.paddingRatio, 0.08)
        resolved.maxFontSize = max(resolved.maxFontSize * scale, 11)
        resolved.minFontSize = min(resolved.maxFontSize, max(resolved.minFontSize * scale, 7))
        resolved.lineSpacing = max(resolved.lineSpacing * scale, 1)
        resolved.isAdaptiveScalingEnabled = true
        return PresentationTextConfiguration(style: resolved)
    }

    var body: some View {
        VStack(spacing: 0) {
            Text(slide.workspaceDisplayLabel(for: language))
                .font(.caption2.weight(.bold))
                .foregroundStyle(.white.opacity(0.85))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .frame(maxWidth: .infinity)
                .background(Color.black.opacity(0.35))

            ZStack {
                PresentationBackgroundLayer(
                    background: nil,
                    defaultBackgroundSettings: defaultBackgroundSettings,
                    blurDefaultBackground: false,
                    showsDefaultWhenEmpty: true
                )
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                GeometryReader { geometry in
                    EditorAdaptivePresentationText(
                        text: slide.text,
                        configuration: thumbnailConfiguration(for: geometry.size),
                        containerSize: geometry.size,
                        sizing: .exact
                    )
                }
                .padding(textInset)
            }
            .aspectRatio(16 / 9, contentMode: .fit)
            .clipped()
            .allowsHitTesting(false)
        }
        .frame(width: thumbnailWidth)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(
                    isSelected ? Color.white.opacity(0.9) : Color.white.opacity(0.08),
                    lineWidth: isSelected ? 2 : 1
                )
        }
        .contentShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}