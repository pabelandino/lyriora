//
//  PlaylistSheets.swift
//  Lyriora
//

import SwiftUI
import UniformTypeIdentifiers

struct PlaylistPickerSheet: View {
    @Bindable var viewModel: AppViewModel
    let kind: LibraryPlaylistKind

    @Environment(\.dismiss) private var dismiss

    @State private var searchText = ""
    @State private var newPlaylistName = ""
    @State private var isCreateFieldVisible = false
    @State private var isProPresenterImportPresented = false
    @State private var importErrorMessage: String?
    @State private var importSuccessMessage: String?
    @State private var includeProPresenterMedia = true
    @State private var importAllProPresenterArchiveMedia = false
    @State private var isImportingProPresenter = false
    @State private var importProgress: ProPresenterImportProgress?

    private var filteredPlaylists: [LibraryPlaylist] {
        let playlists = viewModel.playlists(for: kind)
        guard !LibrarySearch.normalize(searchText).isEmpty else { return playlists }
        return playlists.filter { $0.matchesSearch(searchText) }
    }

    private var isSearching: Bool {
        !LibrarySearch.normalize(searchText).isEmpty
    }

    var body: some View {
        PlaylistModalShell {
            VStack(spacing: 16) {
                PlaylistModalHeader(
                    title: kind.playlistsTitle,
                    subtitle: AppLocalization.text("Organize your library"),
                    systemImage: kind.systemImage,
                    onClose: { dismiss() },
                    primaryAction: { withAnimation(GlassMorphAnimation.standard) { isCreateFieldVisible.toggle() } }
                )

                PlaylistGlassSearchField(text: $searchText, placeholder: AppLocalization.text("Search playlists"))

                if kind == .lyric {
                    VStack(alignment: .leading, spacing: 8) {
                        Toggle(AppLocalization.text("Import lyrics only (skips slide backgrounds)"), isOn: lyricsOnlyImportBinding)
                            .font(.caption)
                            .disabled(isImportingProPresenter)

                        if includeProPresenterMedia {
                            Toggle(AppLocalization.text("Import all media files in archive"), isOn: $importAllProPresenterArchiveMedia)
                                .font(.caption)
                                .disabled(isImportingProPresenter)
                        }

                        Text(AppLocalization.text("Referenced backgrounds are copied and stored on each slide, similar to ProPresenter cues. Large archives can skip media with lyrics-only."))
                            .font(.caption2)
                            .foregroundStyle(.secondary)

                        Button {
                            isProPresenterImportPresented = true
                        } label: {
                            Label(AppLocalization.text("Import ProPresenter playlist"), systemImage: "square.and.arrow.down")
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .buttonStyle(.bordered)
                        .disabled(isImportingProPresenter)
                    }
                }

                if isCreateFieldVisible {
                    createPlaylistCard
                        .transition(.move(edge: .top).combined(with: .opacity))
                }

                ScrollView {
                    LazyVStack(spacing: PlaylistModalMetrics.rowSpacing) {
                        PlaylistGlassSectionLabel(title: AppLocalization.text("Library"), count: totalItemCount)

                        PlaylistGlassRowButton(
                            title: kind.allItemsTitle,
                            subtitle: AppLocalization.text("Show everything in your library"),
                            trailingText: "\(totalItemCount)",
                            isSelected: viewModel.selectedPlaylistID(for: kind) == nil
                        ) {
                            viewModel.clearPlaylistSelection(for: kind)
                            dismiss()
                        }

                        PlaylistGlassSectionLabel(
                            title: AppLocalization.text("Playlists"),
                            count: filteredPlaylists.count
                        )
                        .padding(.top, 4)

                        if filteredPlaylists.isEmpty {
                            PlaylistGlassEmptyState(
                                title: isSearching ? AppLocalization.text("No matches") : AppLocalization.text("No playlists yet"),
                                systemImage: "music.note.list",
                                message: isSearching
                                    ? AppLocalization.text("Try a different search term.")
                                    : kind.emptyGroupMessage
                            )
                        } else {
                            ForEach(filteredPlaylists) { playlist in
                                PlaylistGlassRowButton(
                                    title: playlist.name,
                                    subtitle: AppLocalization.format(
                                        "Updated %@",
                                        playlist.updatedAt.formatted(date: .abbreviated, time: .omitted)
                                    ),
                                    trailingText: "\(playlist.itemIDs.count)",
                                    isSelected: viewModel.selectedPlaylistID(for: kind) == playlist.id
                                ) {
                                    viewModel.selectPlaylist(playlist)
                                    dismiss()
                                }
                                .contextMenu {
                                    Button {
                                        openEditor(for: playlist)
                                    } label: {
                                        Label(AppLocalization.text("Edit"), systemImage: "pencil")
                                    }

                                    Button(role: .destructive) {
                                        viewModel.deletePlaylist(playlist)
                                    } label: {
                                        Label(AppLocalization.text("Delete"), systemImage: "trash")
                                    }
                                }
                                #if os(iOS)
                                .swipeActions(edge: .trailing) {
                                    Button(role: .destructive) {
                                        viewModel.deletePlaylist(playlist)
                                    } label: {
                                        Label(AppLocalization.text("Delete"), systemImage: "trash")
                                    }

                                    Button {
                                        openEditor(for: playlist)
                                    } label: {
                                        Label(AppLocalization.text("Edit"), systemImage: "pencil")
                                    }
                                    .tint(.blue)
                                }
                                #endif
                            }
                        }
                    }
                    .padding(.bottom, 4)
                }
                .transparentScrollContent()
            }
        }
        #if os(iOS)
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
        #endif
        .presentationBackground {
            Color.clear
        }
        #if os(macOS)
        .frame(minWidth: 460, minHeight: 560)
        #endif
        .fileImporter(
            isPresented: $isProPresenterImportPresented,
            allowedContentTypes: proPresenterAllowedTypes,
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                guard let url = urls.first else { return }
                importProPresenterPlaylist(from: url)
            case .failure(let error):
                importErrorMessage = error.localizedDescription
            }
        }
        .alert(AppLocalization.text("Import Failed"), isPresented: importErrorBinding) {
            Button(AppLocalization.text("OK"), role: .cancel) { importErrorMessage = nil }
        } message: {
            Text(importErrorMessage ?? "")
        }
        .overlay {
            if isImportingProPresenter {
                ZStack {
                    Color.black.opacity(0.35).ignoresSafeArea()
                    VStack(spacing: 12) {
                        ProgressView()
                        if let importProgress {
                            Text(importProgress.phase == .media ? AppLocalization.text("Importing media…") : AppLocalization.text("Importing lyrics…"))
                                .font(.subheadline.weight(.semibold))
                            Text(importProgress.currentName)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                            Text(AppLocalization.format("%lld of %lld", importProgress.completed + 1, max(importProgress.total, 1)))
                                .font(.caption2.monospacedDigit())
                                .foregroundStyle(.secondary)
                        } else {
                            Text(AppLocalization.text("Preparing import…"))
                                .font(.subheadline)
                        }
                    }
                    .padding(20)
                    .background(.ultraThickMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
            }
        }
        .alert(AppLocalization.text("Playlist Imported"), isPresented: importSuccessBinding) {
            Button(AppLocalization.text("OK")) {
                importSuccessMessage = nil
                dismiss()
            }
        } message: {
            Text(importSuccessMessage ?? "")
        }
    }

    private var proPresenterAllowedTypes: [UTType] {
        if let type = UTType(filenameExtension: "proplaylist") {
            return [type, .zip]
        }
        return [.zip, .data]
    }

    private var importErrorBinding: Binding<Bool> {
        Binding(
            get: { importErrorMessage != nil },
            set: { if !$0 { importErrorMessage = nil } }
        )
    }

    private var importSuccessBinding: Binding<Bool> {
        Binding(
            get: { importSuccessMessage != nil },
            set: { if !$0 { importSuccessMessage = nil } }
        )
    }

    private var lyricsOnlyImportBinding: Binding<Bool> {
        Binding(
            get: { !includeProPresenterMedia },
            set: { lyricsOnly in
                includeProPresenterMedia = !lyricsOnly
                if lyricsOnly {
                    importAllProPresenterArchiveMedia = false
                }
            }
        )
    }

    private func importProPresenterPlaylist(from url: URL) {
        isImportingProPresenter = true
        importProgress = nil

        Task { @MainActor in
            defer { isImportingProPresenter = false }

            do {
                let summary = try await viewModel.importProPresenterPlaylist(
                    from: url,
                    includeMedia: includeProPresenterMedia,
                    importAllArchiveMedia: importAllProPresenterArchiveMedia,
                    progress: { progress in
                        Task { @MainActor in
                            importProgress = progress
                        }
                    }
                )
                var parts = [
                    AppLocalization.format("Playlist \"%@\" is ready.", summary.playlistName)
                ]
                if summary.createdLyricsCount > 0 {
                    parts.append(AppLocalization.format("%lld new lyrics were added.", summary.createdLyricsCount))
                }
                if summary.matchedExistingCount > 0 {
                    parts.append(AppLocalization.format("%lld lyrics matched existing items.", summary.matchedExistingCount))
                }
                if summary.importedMediaCount > 0 {
                    parts.append(AppLocalization.format("%lld media files are in your library.", summary.importedMediaCount))
                }
                if summary.skippedCount > 0 {
                    parts.append(AppLocalization.format("%lld presentation(s) could not be resolved.", summary.skippedCount))
                }
                importSuccessMessage = parts.joined(separator: " ")
            } catch {
                importErrorMessage = error.localizedDescription
            }
        }
    }

    private var createPlaylistCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(AppLocalization.text("New playlist"))
                .font(.caption.weight(.bold))
                .foregroundStyle(.secondary)
                .textCase(.uppercase)

            HStack(spacing: 10) {
                TextField(AppLocalization.text("Name"), text: $newPlaylistName)
                    .textFieldStyle(.plain)
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .glassEffect(.regular.interactive(), in: .capsule)
                    .glassControlBorder(Capsule())
                    .onSubmit(createPlaylist)

                Button(AppLocalization.text("Create")) { createPlaylist() }
                    .font(.subheadline.weight(.bold))
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .glassEffect(.regular.interactive(), in: .capsule)
                    .glassControlBorder(Capsule())
                    .disabled(newPlaylistName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .padding(12)
        .background {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(.clear)
                .glassEffect(.regular, in: .rect(cornerRadius: 18, style: .continuous))
                .glassControlBorder(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
    }

    private var totalItemCount: Int {
        switch kind {
        case .lyric: viewModel.lyrics.count
        case .image: viewModel.imageAssets.count
        case .video: viewModel.videoAssets.count
        }
    }

    private func createPlaylist() {
        guard let playlist = viewModel.createPlaylist(name: newPlaylistName, kind: kind) else { return }
        newPlaylistName = ""
        isCreateFieldVisible = false
        openEditor(for: playlist)
        dismiss()
    }

    private func openEditor(for playlist: LibraryPlaylist) {
        viewModel.playlistEditorTargetID = playlist.id
        viewModel.playlistPickerKind = kind
        viewModel.isPlaylistEditorPresented = true
    }
}

struct PlaylistEditorSheet: View {
    @Bindable var viewModel: AppViewModel
    let kind: LibraryPlaylistKind
    let playlistID: UUID?

    @Environment(\.dismiss) private var dismiss

    @State private var playlistName = ""
    @State private var workingItemIDs: [UUID] = []
    @State private var availableSearchText = ""
    @State private var selectedAvailableIDs: Set<UUID> = []

    private var resolvedPlaylist: LibraryPlaylist? {
        if let playlistID {
            return viewModel.playlists.first { $0.id == playlistID }
        }
        return nil
    }

    private var availableItems: [UUID] {
        allItemIDs.filter { !workingItemIDs.contains($0) }
    }

    private var filteredAvailableItems: [UUID] {
        guard !LibrarySearch.normalize(availableSearchText).isEmpty else {
            return availableItems
        }

        return availableItems.filter { itemID in
            viewModel.playlistItemMatchesSearch(itemID, kind: kind, query: availableSearchText)
        }
    }

    private var availableSearchPlaceholder: String {
        switch kind {
        case .lyric: AppLocalization.text("Search title or lyrics")
        case .image: AppLocalization.text("Search images")
        case .video: AppLocalization.text("Search videos")
        }
    }

    private var showsMediaPreview: Bool {
        kind == .image || kind == .video
    }

    private var allItemIDs: [UUID] {
        switch kind {
        case .lyric: viewModel.lyrics.map(\.id)
        case .image: viewModel.imageAssets.map(\.id)
        case .video: viewModel.videoAssets.map(\.id)
        }
    }

    var body: some View {
        PlaylistModalShell {
            VStack(spacing: 16) {
                PlaylistModalHeader(
                    title: resolvedPlaylist == nil
                        ? AppLocalization.text("New Playlist")
                        : AppLocalization.text("Edit Playlist"),
                    subtitle: kind.title,
                    systemImage: kind.systemImage,
                    onClose: { dismiss() }
                )

                PlaylistGlassNameField(name: $playlistName)

                Text(AppLocalization.text("Drag items into the playlist, or select multiple and tap Add."))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 14) {
                    PlaylistGlassColumn(
                        title: AppLocalization.text("Library"),
                        badge: selectedAvailableIDs.isEmpty ? nil : "+\(selectedAvailableIDs.count)"
                    ) {
                        VStack(spacing: 10) {
                            HStack {
                                Spacer()
                                if !selectedAvailableIDs.isEmpty {
                                    Button(AppLocalization.text("Add selected")) { addSelectedItems() }
                                        .font(.caption.weight(.bold))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .glassEffect(.regular.interactive(), in: .capsule)
                                }
                            }

                            PlaylistGlassSearchField(
                                text: $availableSearchText,
                                placeholder: availableSearchPlaceholder
                            )

                            ScrollView {
                                LazyVStack(spacing: PlaylistModalMetrics.rowSpacing) {
                                    ForEach(filteredAvailableItems, id: \.self) { itemID in
                                        availableRow(for: itemID)
                                    }
                                }
                                .padding(.bottom, 4)
                            }
                            .transparentScrollContent()
                        }
                    }

                    PlaylistGlassColumn(
                        title: AppLocalization.text("In playlist"),
                        badge: "\(workingItemIDs.count)"
                    ) {
                        ScrollView {
                            LazyVStack(spacing: PlaylistModalMetrics.rowSpacing) {
                                if workingItemIDs.isEmpty {
                                    PlaylistGlassEmptyState(
                                        title: AppLocalization.text("Empty playlist"),
                                        systemImage: "tray",
                                        message: AppLocalization.text("Drop items here from the library.")
                                    )
                                } else {
                                    ForEach(workingItemIDs, id: \.self) { itemID in
                                        playlistRow(for: itemID)
                                    }
                                }
                            }
                            .padding(.bottom, 4)
                        }
                        .transparentScrollContent()
                        .dropDestination(for: String.self) { items, _ in
                            guard let rawID = items.first, let itemID = UUID(uuidString: rawID) else { return false }
                            addItem(itemID)
                            return true
                        }
                    }
                }
                .frame(maxHeight: .infinity)

                PlaylistModalActionBar(
                    cancelTitle: AppLocalization.text("Cancel"),
                    confirmTitle: AppLocalization.text("Save Playlist"),
                    isConfirmDisabled: playlistName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                    onCancel: { dismiss() },
                    onConfirm: savePlaylist
                )
            }
        }
        .onAppear(perform: loadInitialState)
        #if os(iOS)
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
        #endif
        .presentationBackground {
            Color.clear
        }
        #if os(macOS)
        .frame(minWidth: 860, minHeight: 620)
        #endif
    }

    @ViewBuilder
    private func availableRow(for itemID: UUID) -> some View {
        let isSelected = selectedAvailableIDs.contains(itemID)

        HStack(spacing: 10) {
            if showsMediaPreview, let fileURL = viewModel.mediaFileURL(for: itemID, kind: kind) {
                PlaylistMediaPreview(url: fileURL, kind: kind == .image ? .image : .video)
            } else if kind == .lyric,
                      let lyric = viewModel.lyrics.first(where: { $0.id == itemID }) {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(LyricGradient.linearGradient(for: lyric.colorSeed))
                    .frame(width: 8, height: 44)
            }

            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(isSelected ? .green : .secondary)
                .font(.title3)

            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.playlistItemLabel(for: itemID, kind: kind))
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(showsMediaPreview ? 1 : 2)

                if kind == .lyric, !availableSearchText.isEmpty,
                   let lyric = viewModel.lyrics.first(where: { $0.id == itemID }),
                   let snippet = lyric.searchMatchSnippet(matching: availableSearchText) {
                    Text(snippet)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "line.3.horizontal")
                .foregroundStyle(.tertiary)
        }
        .playlistItemGlassRow(isHighlighted: isSelected)
        .contentShape(RoundedRectangle(cornerRadius: PlaylistModalMetrics.rowCornerRadius, style: .continuous))
        .onTapGesture { toggleSelection(for: itemID) }
        .draggable(itemID.uuidString)
    }

    @ViewBuilder
    private func playlistRow(for itemID: UUID) -> some View {
        HStack(spacing: 10) {
            if showsMediaPreview, let fileURL = viewModel.mediaFileURL(for: itemID, kind: kind) {
                PlaylistMediaPreview(url: fileURL, kind: kind == .image ? .image : .video)
            } else if kind == .lyric,
                      let lyric = viewModel.lyrics.first(where: { $0.id == itemID }) {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(LyricGradient.linearGradient(for: lyric.colorSeed))
                    .frame(width: 8, height: 44)
            }

            Image(systemName: "line.3.horizontal")
                .foregroundStyle(.tertiary)

            Text(viewModel.playlistItemLabel(for: itemID, kind: kind))
                .font(.subheadline.weight(.semibold))
                .lineLimit(showsMediaPreview ? 1 : 2)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button { removeItem(itemID) } label: {
                GlassCircleIcon(systemName: "minus", diameter: 32, symbolSize: 13)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(AppLocalization.text("Remove from playlist"))
        }
        .playlistItemGlassRow(isHighlighted: true)
        .draggable(itemID.uuidString)
        .dropDestination(for: String.self) { items, _ in
            guard let rawID = items.first, let droppedID = UUID(uuidString: rawID) else { return false }
            reorderDrop(moving: droppedID, onto: itemID)
            return true
        }
    }

    private func loadInitialState() {
        if let resolvedPlaylist {
            playlistName = resolvedPlaylist.name
            workingItemIDs = resolvedPlaylist.itemIDs
        } else {
            playlistName = ""
            workingItemIDs = []
        }
    }

    private func toggleSelection(for itemID: UUID) {
        withAnimation(GlassMorphAnimation.standard) {
            if selectedAvailableIDs.contains(itemID) {
                selectedAvailableIDs.remove(itemID)
            } else {
                selectedAvailableIDs.insert(itemID)
            }
        }
    }

    private func addSelectedItems() {
        for itemID in selectedAvailableIDs {
            addItem(itemID)
        }
        selectedAvailableIDs.removeAll()
    }

    private func addItem(_ itemID: UUID) {
        guard allItemIDs.contains(itemID), !workingItemIDs.contains(itemID) else { return }
        withAnimation(GlassMorphAnimation.standard) {
            workingItemIDs.append(itemID)
        }
    }

    private func removeItem(_ itemID: UUID) {
        withAnimation(GlassMorphAnimation.standard) {
            workingItemIDs.removeAll { $0 == itemID }
        }
    }

    private func reorderDrop(moving sourceID: UUID, onto targetID: UUID) {
        guard sourceID != targetID else { return }

        if !workingItemIDs.contains(sourceID) {
            addItem(sourceID)
        }

        guard let sourceIndex = workingItemIDs.firstIndex(of: sourceID) else { return }

        var items = workingItemIDs
        items.remove(at: sourceIndex)

        if let targetIndex = items.firstIndex(of: targetID) {
            items.insert(sourceID, at: targetIndex)
        } else {
            items.append(sourceID)
        }

        withAnimation(GlassMorphAnimation.standard) {
            workingItemIDs = items
        }
    }

    private func savePlaylist() {
        viewModel.savePlaylist(
            id: playlistID,
            name: playlistName,
            kind: kind,
            itemIDs: workingItemIDs
        )
        dismiss()
    }
}

private struct PlaylistMediaPreview: View {
    let url: URL
    let kind: MediaAssetKind

    private let size: CGFloat = 52

    var body: some View {
        Group {
            switch kind {
            case .image:
                PlaylistImagePreview(url: url)
            case .video:
                PlaylistVideoPreview(url: url)
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .strokeBorder(.white.opacity(0.22), lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.18), radius: 4, y: 2)
    }
}

private struct PlaylistImagePreview: View {
    let url: URL
    @State private var image: Image?

    var body: some View {
        Group {
            if let image {
                image
                    .resizable()
                    .scaledToFill()
            } else {
                Color.black.opacity(0.2)
                    .overlay {
                        Image(systemName: "photo")
                            .foregroundStyle(.secondary)
                    }
            }
        }
        .task(id: url) {
            image = LocalImageDecoder.loadImage(from: url, tier: .thumbnail)
        }
    }
}

private struct PlaylistVideoPreview: View {
    let url: URL
    @State private var image: Image?

    var body: some View {
        ZStack {
            Group {
                if let image {
                    image
                        .resizable()
                        .scaledToFill()
                } else {
                    Color.black.opacity(0.35)
                }
            }

            Image(systemName: "play.fill")
                .font(.caption2.weight(.bold))
                .foregroundStyle(.white.opacity(0.95))
                .padding(7)
                .background(.black.opacity(0.38), in: Circle())
        }
        .task(id: url) {
            let metadata = await VideoAssetMetadataLoader.load(from: url)
            image = metadata.thumbnail
        }
    }
}
