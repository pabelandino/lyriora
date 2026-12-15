//
//  MediaLibraryPanelView.swift
//  Lyriora
//

import PhotosUI
import SwiftUI
import UniformTypeIdentifiers

#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

struct MediaLibraryPanelView: View {
    @Bindable var viewModel: AppViewModel
    @Binding var imagesGridExpanded: Bool
    @Binding var videosGridExpanded: Bool
    @Binding var imageSearchText: String
    @Binding var videoSearchText: String

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    init(
        viewModel: AppViewModel,
        imagesGridExpanded: Binding<Bool> = .constant(false),
        videosGridExpanded: Binding<Bool> = .constant(false),
        imageSearchText: Binding<String> = .constant(""),
        videoSearchText: Binding<String> = .constant("")
    ) {
        self.viewModel = viewModel
        _imagesGridExpanded = imagesGridExpanded
        _videosGridExpanded = videosGridExpanded
        _imageSearchText = imageSearchText
        _videoSearchText = videoSearchText
    }

    var body: some View {
        VStack(spacing: workspaceCompactLayout ? 8 : 16) {
            ImageLibrarySection(
                viewModel: viewModel,
                searchText: $imageSearchText,
                isGridExpanded: $imagesGridExpanded
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .reportMediaSectionFrame(.images)

            VideoLibrarySection(
                viewModel: viewModel,
                searchText: $videoSearchText,
                isGridExpanded: $videosGridExpanded
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .reportMediaSectionFrame(.videos)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .alert("Media import", isPresented: mediaImportErrorPresented) {
            Button("OK", role: .cancel) {
                viewModel.mediaImportErrorMessage = nil
            }
        } message: {
            Text(viewModel.mediaImportErrorMessage ?? "")
        }
    }

    private var mediaImportErrorPresented: Binding<Bool> {
        Binding(
            get: { viewModel.mediaImportErrorMessage != nil },
            set: { isPresented in
                if !isPresented {
                    viewModel.mediaImportErrorMessage = nil
                }
            }
        )
    }

    static func expandedImagesOverlay(
        viewModel: AppViewModel,
        assets: [MediaAsset],
        onClose: @escaping () -> Void
    ) -> some View {
        MediaLibraryExpandedOverlay(
            title: "Images",
            systemImage: "photo.on.rectangle.angled",
            onClose: onClose
        ) {
            LazyVGrid(
                columns: MediaLibraryLayout.expandedGridColumns,
                alignment: .center,
                spacing: MediaLibraryLayout.expandedCellSpacing
            ) {
                ForEach(assets) { asset in
                    MediaThumbnailView(
                        asset: asset,
                        fileURL: viewModel.imageURL(for: asset),
                        isSelected: viewModel.isBackgroundSelected(asset),
                        layoutStyle: .expandedGrid,
                        onSelect: { viewModel.selectBackgroundMedia(withID: asset.id) },
                        onRename: {},
                        onRemove: { viewModel.deleteMediaAsset(asset) }
                    )
                    .frame(maxWidth: .infinity, alignment: .top)
                }
            }
        }
    }

    static func expandedVideosOverlay(
        viewModel: AppViewModel,
        assets: [MediaAsset],
        onClose: @escaping () -> Void
    ) -> some View {
        MediaLibraryExpandedOverlay(
            title: "Videos",
            systemImage: "film.stack",
            onClose: onClose
        ) {
            LazyVGrid(
                columns: MediaLibraryLayout.expandedGridColumns,
                alignment: .center,
                spacing: MediaLibraryLayout.expandedCellSpacing
            ) {
                ForEach(assets) { asset in
                    MediaThumbnailView(
                        asset: asset,
                        fileURL: viewModel.videoURL(for: asset),
                        isSelected: viewModel.isBackgroundSelected(asset),
                        layoutStyle: .expandedGrid,
                        showsDuration: true,
                        durationLabel: viewModel.videoDurationLabel(for: asset),
                        onEnsureDuration: { await viewModel.ensureVideoDuration(for: asset) },
                        onSelect: { viewModel.selectBackgroundMedia(withID: asset.id) },
                        onRename: {},
                        onRemove: { viewModel.deleteMediaAsset(asset) }
                    )
                    .frame(maxWidth: .infinity, alignment: .top)
                }
            }
        }
    }
}

private extension View {
    func reportMediaSectionFrame(_ kind: MediaSectionKind) -> some View {
        background {
            GeometryReader { proxy in
                Color.clear.preference(
                    key: MediaSectionFramesKey.self,
                    value: [kind: proxy.frame(in: .named("mainWorkspace"))]
                )
            }
        }
    }
}

private struct ImageLibrarySection: View {
    @Bindable var viewModel: AppViewModel
    @Binding var searchText: String
    @Binding var isGridExpanded: Bool
    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout
    @State private var assetPendingRename: MediaAsset?
    @State private var renameDraft = ""

    private var filteredAssets: [MediaAsset] {
        viewModel.filteredMediaAssets(
            kind: .image,
            searchText: searchText,
            playlistID: viewModel.selectedImagePlaylistID
        )
    }

    private var isPlaylistFiltered: Bool {
        viewModel.selectedImagePlaylistID != nil
    }

    var body: some View {
        GlassPanel(cornerRadius: 22) {
            VStack(spacing: workspaceCompactLayout ? 6 : 8) {
                LibraryMorphSearchHeader(
                    title: "Images",
                    systemImage: "photo.on.rectangle.angled",
                    searchText: $searchText,
                    placeholder: "Search images",
                    iconOnlyTitle: true,
                    titleIconPointSize: workspaceCompactLayout ? 18 : 22,
                    leading: {
                        MediaLibraryGridToggle(isGridExpanded: $isGridExpanded)
                    },
                    trailing: {
                        MediaImportToolbarButton(
                            title: "Images",
                            kind: .image,
                            viewModel: viewModel
                        )
                    }
                )
                .padding(.top, workspaceCompactLayout ? 8 : 10)

                PlaylistFilterBar(kind: .image, viewModel: viewModel)
                    .padding(.horizontal, 12)

                if let scopeNote = viewModel.activeLyricMediaScopeDescription {
                    Text(scopeNote)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 12)
                }

                ScrollView {
                    imageAssetList
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                }
                .clippedPanelScrollContent()
            }
            .padding(.bottom, 4)
        }
        .renameMediaAlert(
            asset: $assetPendingRename,
            draft: $renameDraft,
            onSave: { asset, name in
                viewModel.renameMediaAsset(asset, to: name)
            }
        )
    }

    @ViewBuilder
    private var imageAssetList: some View {
        if filteredAssets.isEmpty, !LibrarySearch.normalize(searchText).isEmpty || isPlaylistFiltered {
            if !LibrarySearch.normalize(searchText).isEmpty {
                LibrarySearchEmptyState(query: searchText)
            } else {
                Text("This playlist is empty")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
            }
        } else {
            LazyVStack(spacing: 10) {
                ForEach(filteredAssets) { asset in
                    imageThumbnail(for: asset)
                        .id(asset.id)
                }
            }
        }
    }

    private func imageThumbnail(for asset: MediaAsset) -> some View {
        MediaThumbnailView(
            asset: asset,
            fileURL: viewModel.imageURL(for: asset),
            isSelected: viewModel.isBackgroundSelected(asset),
            usageSubtitle: viewModel.mediaUsageSubtitle(for: asset),
            onSelect: { viewModel.selectBackgroundMedia(withID: asset.id) },
            onRename: {
                renameDraft = asset.listLabel
                assetPendingRename = asset
            },
            onRemove: { viewModel.deleteMediaAsset(asset) },
            addToPlaylistActions: playlistActions(for: asset.id, kind: .image)
        )
    }

    private func playlistActions(for assetID: UUID, kind: LibraryPlaylistKind) -> [GlassOverflowMenu.Action] {
        MediaLibraryPlaylistActions.make(for: assetID, kind: kind, viewModel: viewModel)
    }
}

private struct VideoLibrarySection: View {
    @Bindable var viewModel: AppViewModel
    @Binding var searchText: String
    @Binding var isGridExpanded: Bool
    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout
    @State private var assetPendingRename: MediaAsset?
    @State private var renameDraft = ""
    @State private var isYouTubeLinkAlertPresented = false
    @State private var youtubeLinkDraft = ""

    private var filteredAssets: [MediaAsset] {
        viewModel.filteredMediaAssets(
            kind: .video,
            searchText: searchText,
            playlistID: viewModel.selectedVideoPlaylistID
        )
    }

    private var isPlaylistFiltered: Bool {
        viewModel.selectedVideoPlaylistID != nil
    }

    var body: some View {
        GlassPanel(cornerRadius: 22) {
            VStack(spacing: workspaceCompactLayout ? 6 : 8) {
                LibraryMorphSearchHeader(
                    title: "Videos",
                    systemImage: "film.stack",
                    searchText: $searchText,
                    placeholder: "Search videos",
                    iconOnlyTitle: true,
                    titleIconPointSize: workspaceCompactLayout ? 18 : 22,
                    leading: {
                        MediaLibraryGridToggle(isGridExpanded: $isGridExpanded)
                    },
                    trailing: {
                        HStack(spacing: 8) {
                            YouTubeLinkToolbarButton(
                                onPaste: {
                                    youtubeLinkDraft = ClipboardLinkReader.string ?? ""
                                    isYouTubeLinkAlertPresented = true
                                }
                            )
                            MediaImportToolbarButton(
                                title: "Videos",
                                kind: .video,
                                viewModel: viewModel
                            )
                        }
                    }
                )
                .padding(.top, workspaceCompactLayout ? 8 : 10)

                PlaylistFilterBar(kind: .video, viewModel: viewModel)
                    .padding(.horizontal, 12)

                if let scopeNote = viewModel.activeLyricMediaScopeDescription {
                    Text(scopeNote)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 12)
                }

                ScrollView {
                    videoAssetList
                        .padding(.horizontal, 12)
                        .padding(.bottom, 12)
                }
                .clippedPanelScrollContent()
            }
            .padding(.bottom, 4)
        }
        .renameMediaAlert(
            asset: $assetPendingRename,
            draft: $renameDraft,
            onSave: { asset, name in
                viewModel.renameMediaAsset(asset, to: name)
            }
        )
        .sheet(isPresented: $isYouTubeLinkAlertPresented) {
            YouTubeLinkEntrySheet(
                linkDraft: $youtubeLinkDraft,
                onAdd: {
                    viewModel.addYouTubeBackground(from: youtubeLinkDraft)
                    youtubeLinkDraft = ""
                    isYouTubeLinkAlertPresented = false
                },
                onCancel: {
                    youtubeLinkDraft = ""
                    isYouTubeLinkAlertPresented = false
                }
            )
        }
    }

    @ViewBuilder
    private var videoAssetList: some View {
        if filteredAssets.isEmpty, !LibrarySearch.normalize(searchText).isEmpty || isPlaylistFiltered {
            if !LibrarySearch.normalize(searchText).isEmpty {
                LibrarySearchEmptyState(query: searchText)
            } else {
                Text("This playlist is empty")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
            }
        } else {
            LazyVStack(spacing: 10) {
                ForEach(filteredAssets) { asset in
                    videoThumbnail(for: asset)
                        .id(asset.fileName)
                }
            }
        }
    }

    private func playlistActions(for assetID: UUID, kind: LibraryPlaylistKind) -> [GlassOverflowMenu.Action] {
        MediaLibraryPlaylistActions.make(for: assetID, kind: kind, viewModel: viewModel)
    }

    private func videoThumbnail(for asset: MediaAsset) -> some View {
        MediaThumbnailView(
            asset: asset,
            fileURL: viewModel.videoURL(for: asset),
            isSelected: viewModel.isBackgroundSelected(asset),
            usageSubtitle: viewModel.mediaUsageSubtitle(for: asset),
            showsDuration: true,
            durationLabel: viewModel.videoDurationLabel(for: asset),
            onEnsureDuration: durationLoader(for: asset),
            onSelect: { viewModel.selectBackgroundMedia(withID: asset.id) },
            onRename: {
                renameDraft = asset.listLabel
                assetPendingRename = asset
            },
            onRemove: { viewModel.deleteMediaAsset(asset) },
            addToPlaylistActions: playlistActions(for: asset.id, kind: .video)
        )
    }

    private func durationLoader(for asset: MediaAsset) -> (() async -> Void)? {
        { await viewModel.ensureVideoDuration(for: asset) }
    }
}

private enum MediaLibraryPlaylistActions {
    static func make(
        for assetID: UUID,
        kind: LibraryPlaylistKind,
        viewModel: AppViewModel
    ) -> [GlassOverflowMenu.Action] {
        let playlists = viewModel.playlists(for: kind)
        guard !playlists.isEmpty else { return [] }

        return playlists.map { playlist in
            GlassOverflowMenu.Action(
                title: playlist.name,
                systemImage: playlist.itemIDs.contains(assetID) ? "checkmark" : "music.note.list",
                handler: {
                    if playlist.itemIDs.contains(assetID) {
                        viewModel.removeItem(from: playlist.id, itemID: assetID)
                    } else {
                        viewModel.addItems(to: playlist.id, itemIDs: [assetID])
                    }
                }
            )
        }
    }
}

private struct YouTubeLinkToolbarButton: View {
    let onPaste: () -> Void

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout

    var body: some View {
        Button(action: onPaste) {
            GlassCircleIcon(
                systemName: "link",
                diameter: LibraryPanelMetrics.actionDiameter(compact: workspaceCompactLayout),
                symbolSize: LibraryPanelMetrics.actionSymbolSize(compact: workspaceCompactLayout)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Add YouTube link")
    }
}

private enum ClipboardLinkReader {
    static var string: String? {
        #if canImport(UIKit)
        UIPasteboard.general.string
        #elseif os(macOS)
        NSPasteboard.general.string(forType: .string)
        #else
        nil
        #endif
    }
}

private struct YouTubeLinkEntrySheet: View {
    @Binding var linkDraft: String
    let onAdd: () -> Void
    let onCancel: () -> Void

    @FocusState private var isFieldFocused: Bool

    private let placeholder = "https://youtube.com/watch?v=…"

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("Paste a YouTube URL to use it as a background video.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                TextField("", text: $linkDraft, prompt: Text(placeholder))
                    #if os(iOS)
                    .textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder)
                    #elseif os(macOS)
                    .textFieldStyle(.roundedBorder)
                    #endif
                    .autocorrectionDisabled()
                    #if os(iOS)
                    .keyboardType(.URL)
                    #endif
                    .focused($isFieldFocused)

                Spacer(minLength: 0)
            }
            .padding(20)
            .frame(minWidth: 360, minHeight: 140)
            .navigationTitle("YouTube Link")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: onCancel)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", action: onAdd)
                        .disabled(YouTubeLinkParser.videoID(from: linkDraft) == nil)
                }
            }
            .onAppear {
                isFieldFocused = true
            }
        }
        #if os(iOS)
        .presentationDetents([.medium])
        #endif
    }
}

private struct MediaImportToolbarButton: View {
    let title: String
    let kind: MediaAssetKind
    @Bindable var viewModel: AppViewModel

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout
    @State private var isSourceDialogPresented = false
    @State private var isPhotoPickerPresented = false
    @State private var isFileImporterPresented = false

    var body: some View {
        Button {
            isSourceDialogPresented = true
        } label: {
            GlassCircleIcon(
                systemName: "plus",
                diameter: LibraryPanelMetrics.actionDiameter(compact: workspaceCompactLayout),
                symbolSize: LibraryPanelMetrics.actionSymbolSize(compact: workspaceCompactLayout)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Add \(title.lowercased())")
        .background {
            if kind == .image {
                Color.clear.appTourAnchor(.media)
            }
        }
        .confirmationDialog(
            "Add \(title)",
            isPresented: $isSourceDialogPresented,
            titleVisibility: .visible
        ) {
            Button("Photo Library") {
                #if os(macOS)
                Task { @MainActor in
                    try? await Task.sleep(for: .milliseconds(200))
                    isPhotoPickerPresented = true
                }
                #else
                isPhotoPickerPresented = true
                #endif
            }

            Button("Files") {
                #if os(macOS)
                importFromMacFilePanel()
                #else
                isFileImporterPresented = true
                #endif
            }

            Button("Cancel", role: .cancel) {}
        } message: {
            Text("Choose where to import \(title.lowercased()) from.")
        }
        .photosPicker(
            isPresented: $isPhotoPickerPresented,
            selection: photoPickerSelection,
            maxSelectionCount: 10,
            matching: kind == .image ? .images : .videos
        )
        .fileImporter(
            isPresented: $isFileImporterPresented,
            allowedContentTypes: kind == .image ? MediaImportContentTypes.images : MediaImportContentTypes.videos,
            allowsMultipleSelection: true
        ) { result in
            switch result {
            case .success(let urls):
                Task {
                    switch kind {
                    case .image:
                        await viewModel.importImageFiles(from: urls)
                    case .video:
                        await viewModel.importVideoFiles(from: urls)
                    }
                }
            case .failure:
                break
            }
        }
    }

    private var photoPickerSelection: Binding<[PhotosPickerItem]> {
        switch kind {
        case .image:
            $viewModel.selectedPhotoItems
        case .video:
            $viewModel.selectedVideoItems
        }
    }

    #if os(macOS)
    private func importFromMacFilePanel() {
        let types = kind == .image ? MediaImportContentTypes.images : MediaImportContentTypes.videosAndAudio
        let urls = MacFileImportPanel.pickFiles(
            contentTypes: types,
            allowsMultipleSelection: true
        )
        guard !urls.isEmpty else { return }
        Task {
            switch kind {
            case .image:
                await viewModel.importImageFiles(from: urls)
            case .video:
                await viewModel.importVideoFiles(from: urls)
            }
        }
    }
    #endif
}

private enum MediaThumbnailLayoutStyle {
    case listRail
    case expandedGrid
}

private enum MediaImportContentTypes {
    static let images: [UTType] = [.image, .jpeg, .png, .heic, .gif, .webP, .tiff]
    static let videos: [UTType] = [.movie, .video, .mpeg4Movie, .quickTimeMovie, .avi]
    static var videosAndAudio: [UTType] {
        videos + [.mpeg4Audio, .mp3, .wav, .aiff, .audio]
    }
}

private struct MediaThumbnailView: View {
    let asset: MediaAsset
    let fileURL: URL
    var isSelected: Bool = false
    var usageSubtitle: String? = nil
    var thumbnailHeight: CGFloat? = nil
    var layoutStyle: MediaThumbnailLayoutStyle = .listRail
    var showsDuration: Bool = false
    var durationLabel: String? = nil
    var onEnsureDuration: (() async -> Void)? = nil
    let onSelect: () -> Void
    let onRename: () -> Void
    let onRemove: () -> Void
    var addToPlaylistActions: [GlassOverflowMenu.Action] = []

    @Environment(\.workspaceCompactLayout) private var workspaceCompactLayout
    @State private var displayedDurationLabel: String?
    @State private var thumbnailPixelSize: CGSize?

    private var cornerRadius: CGFloat {
        layoutStyle == .expandedGrid ? MediaLibraryLayout.expandedGridThumbnailCornerRadius : 14
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
    }

    private var expandedThumbSize: CGSize {
        MediaLibraryLayout.expandedThumbnailSize(aspectRatio: thumbnailAspectRatio)
    }

    private var resolvedDurationLabel: String {
        displayedDurationLabel ?? durationLabel ?? "--:--"
    }

    private var resolvedThumbnailHeight: CGFloat {
        thumbnailHeight ?? (workspaceCompactLayout ? 72 : 88)
    }

    private var thumbnailAspectRatio: CGFloat {
        guard let thumbnailPixelSize,
              thumbnailPixelSize.width > 0,
              thumbnailPixelSize.height > 0 else {
            return asset.kind == .image ? 4 / 3 : 16 / 9
        }
        return thumbnailPixelSize.width / thumbnailPixelSize.height
    }

    private var menuIconSize: CGFloat {
        if layoutStyle == .expandedGrid {
            return 30
        }
        return workspaceCompactLayout ? 32 : 36
    }

    var body: some View {
        Group {
            if layoutStyle == .expandedGrid {
                expandedGridBody
            } else {
                listRailBody
            }
        }
        .onAppear {
            refreshThumbnailPixelSize()
            if let durationLabel {
                displayedDurationLabel = durationLabel
            }
        }
        .onChange(of: durationLabel) { _, newValue in
            if let newValue {
                displayedDurationLabel = newValue
            }
        }
        .task(id: asset.fileName) {
            refreshThumbnailPixelSize()
            guard showsDuration else { return }
            await onEnsureDuration?()
            refreshThumbnailPixelSize()
        }
    }

    private var listRailBody: some View {
        VStack(alignment: .leading, spacing: workspaceCompactLayout ? 4 : 6) {
            thumbnailChrome {
                thumbnailContent(scaling: .fill)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .frame(height: resolvedThumbnailHeight)
                    .clipped()
            }

            thumbnailCaption
        }
    }

    private var expandedGridBody: some View {
        let size = expandedThumbSize

        return VStack(spacing: 4) {
            ZStack(alignment: .topTrailing) {
                Button(action: onSelect) {
                    ZStack {
                        Color.black.opacity(0.14)
                        thumbnailContent(scaling: .fit)
                    }
                    .frame(width: size.width, height: size.height)
                    .clipShape(shape)
                    .overlay {
                        if isSelected {
                            shape.strokeBorder(.white.opacity(0.9), lineWidth: 2.5)
                        }
                    }
                    .contentShape(shape)
                }
                .buttonStyle(.plain)

                GlassOverflowMenu(
                    actions: overflowActions,
                    iconSize: menuIconSize
                )
                .padding(4)
                .accessibilityLabel("Media options")

                if showsDuration {
                    Text(resolvedDurationLabel)
                        .font(.caption2.weight(.semibold))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .glassEffect(.regular, in: .capsule)
                        .frame(width: size.width, height: size.height, alignment: .bottomLeading)
                        .padding(6)
                        .allowsHitTesting(false)
                }
            }
            .frame(width: size.width, height: size.height)
            .frame(maxWidth: .infinity)

            Button(action: onRename) {
                Text(asset.listLabel)
                    .font(.caption2.weight(.medium))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .frame(width: size.width, alignment: .leading)
            }
            .buttonStyle(.plain)
            .frame(maxWidth: .infinity)
            .accessibilityHint("Rename media")
        }
        .accessibilityLabel(asset.listLabel)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private func thumbnailChrome<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        Button(action: onSelect) {
            content()
                .clipShape(shape)
                .overlay {
                    if isSelected {
                        shape.strokeBorder(.white.opacity(0.9), lineWidth: 2.5)
                    }
                }
                .contentShape(shape)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            if layoutStyle == .listRail {
                GlassOverflowMenu(
                    actions: overflowActions,
                    iconSize: menuIconSize
                )
                .padding(6)
                .accessibilityLabel("Media options")
            }
        }
        .overlay(alignment: .bottomLeading) {
            if layoutStyle == .listRail, showsDuration {
                Text(resolvedDurationLabel)
                    .font(.caption2.weight(.semibold))
                    .padding(.horizontal, 6)
                    .padding(.vertical, 3)
                    .glassEffect(.regular, in: .capsule)
                    .padding(8)
                    .allowsHitTesting(false)
            }
        }
        .accessibilityLabel(asset.listLabel)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var thumbnailCaption: some View {
        VStack(alignment: .leading, spacing: 2) {
            Button(action: onRename) {
                Text(asset.listLabel)
                    .font(workspaceCompactLayout ? .caption2.weight(.medium) : .caption.weight(.medium))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 2)
            }
            .buttonStyle(.plain)
            .accessibilityHint("Rename media")

            if let usageSubtitle {
                Text(usageSubtitle)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .lineLimit(2)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 2)
            }
        }
    }

    private func refreshThumbnailPixelSize() {
        let thumbnailBudget = LocalImageDecoder.Tier.thumbnail.maxPixelSize
        if let entry = LocalImageCache.entry(for: fileURL, maxPixelSize: thumbnailBudget),
           entry.size.width > 0, entry.size.height > 0 {
            thumbnailPixelSize = entry.size
            return
        }
        if asset.kind == .image,
           let size = LocalFileImageBackground.loadImageSize(from: fileURL),
           size.width > 0,
           size.height > 0 {
            thumbnailPixelSize = size
        }
    }

    private var overflowActions: [GlassOverflowMenu.Action] {
        var actions: [GlassOverflowMenu.Action] = [
            .init(title: AppLocalization.text("Rename"), systemImage: "pencil", handler: onRename)
        ]

        if !addToPlaylistActions.isEmpty {
            actions.append(contentsOf: addToPlaylistActions)
        }

        actions.append(
            .init(title: AppLocalization.text("Delete"), systemImage: "trash", role: .destructive, handler: onRemove)
        )
        return actions
    }

    @ViewBuilder
    private func thumbnailContent(scaling: ContentMode) -> some View {
        if asset.kind == .image {
            LocalFileThumbnailImage(url: fileURL, contentMode: scaling)
        } else if asset.isYouTubeLink,
                  let sourceURL = YouTubeLinkParser.normalizedURL(from: youtubeLinkString),
                  let videoID = YouTubeLinkParser.videoID(from: sourceURL) {
            YouTubeThumbnailView(videoID: videoID)
        } else {
            LocalFileVideoThumbnail(url: fileURL, contentMode: scaling)
        }
    }

    private var youtubeLinkString: String {
        (try? String(contentsOf: fileURL, encoding: .utf8)) ?? ""
    }
}

private extension View {
    func renameMediaAlert(
        asset: Binding<MediaAsset?>,
        draft: Binding<String>,
        onSave: @escaping (MediaAsset, String) -> Void
    ) -> some View {
        alert("Rename", isPresented: Binding(
            get: { asset.wrappedValue != nil },
            set: { isPresented in
                if !isPresented {
                    asset.wrappedValue = nil
                }
            }
        )) {
            TextField("Name", text: draft)

            Button("Save") {
                guard let pendingAsset = asset.wrappedValue else { return }
                onSave(pendingAsset, draft.wrappedValue)
                asset.wrappedValue = nil
            }

            Button("Cancel", role: .cancel) {
                asset.wrappedValue = nil
            }
        } message: {
            Text("Enter a new name for this item.")
        }
    }
}

private struct LocalFileVideoThumbnail: View {
    let url: URL
    var contentMode: ContentMode = .fill

    @State private var image: Image?

    var body: some View {
        ZStack {
            Group {
                if let image {
                    Group {
                        if contentMode == .fill {
                            image.resizable().scaledToFill()
                        } else {
                            image.resizable().scaledToFit()
                        }
                    }
                } else {
                    Color.black.opacity(0.35)
                }
            }

            GlassCircleIcon(systemName: "play.fill", diameter: 42, symbolSize: 16)
        }
        .task(id: url) {
            let thumbnailBudget = LocalImageDecoder.Tier.thumbnail.maxPixelSize
            if let cached = LocalImageCache.entry(for: url, maxPixelSize: thumbnailBudget) {
                image = cached.image
                return
            }

            let metadata = await VideoAssetMetadataLoader.load(from: url)
            if let thumbnail = metadata.thumbnail {
                LocalImageCache.store(
                    image: thumbnail,
                    size: .zero,
                    for: url,
                    maxPixelSize: thumbnailBudget
                )
                image = thumbnail
            }
        }
    }
}

private struct LocalFileThumbnailImage: View {
    let url: URL
    var contentMode: ContentMode = .fill
    @State private var image: Image?

    var body: some View {
        Group {
            if let image {
                Group {
                    if contentMode == .fill {
                        image.resizable().scaledToFill()
                    } else {
                        image.resizable().scaledToFit()
                    }
                }
            } else {
                Image(systemName: "photo")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task(id: url) {
            let thumbnailBudget = LocalImageDecoder.Tier.thumbnail.maxPixelSize
            if let cached = LocalImageCache.entry(for: url, maxPixelSize: thumbnailBudget) {
                image = cached.image
                return
            }

            let size = LocalImageDecoder.pixelSize(from: url) ?? .zero
            if let loadedImage = LocalImageDecoder.loadImage(from: url, tier: .thumbnail) {
                LocalImageCache.store(
                    image: loadedImage,
                    size: size,
                    for: url,
                    maxPixelSize: thumbnailBudget
                )
                image = loadedImage
            }
        }
    }
}
