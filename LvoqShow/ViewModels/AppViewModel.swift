//
//  AppViewModel.swift
//  Lyriora
//

import Foundation
import Observation
import PhotosUI
import SwiftUI
import UniformTypeIdentifiers

struct DocPresentationCue: Equatable {
    var title: String
    var body: String
    var reference: String
    var background: PresentationBackground?
}

@MainActor
@Observable
final class AppViewModel {
    private(set) var lyrics: [LyricDocument] = []
    private(set) var imageAssets: [MediaAsset] = []
    private(set) var videoAssets: [MediaAsset] = []

    var selectedLyricID: UUID?
    var selectedSlideIndex: Int?
    var slidePresentationToken = 0
    var selectedBackgroundAssetID: UUID?
    var presentationBackgroundPreference: PresentationBackgroundPreference = .none

    var showBackground = true
    var showLyrics = true
    var settings = AppSettings.default
    /// Bumped when the in-app language changes so visible labels are rebuilt.
    var languageRevision = 0

    var videoPlaybackMode: VideoPlaybackMode = .loop
    var isVideoPlaying = true
    let videoPlayback = VideoPlaybackController()
    let youtubePlayback = YouTubePlaybackController()
    private(set) var showsVideoPlaybackControls = false
    private(set) var videoStopToken = 0
    private var videoControlsRevealTask: Task<Void, Never>?
    private(set) var videoDurationByFileName: [String: TimeInterval] = [:]

    private(set) var themes: [LyricTheme] = []
    private(set) var playlists: [LibraryPlaylist] = []

    var selectedLyricPlaylistID: UUID?
    var selectedImagePlaylistID: UUID?
    var selectedVideoPlaylistID: UUID?

    var isPlaylistPickerPresented = false
    var isPlaylistEditorPresented = false
    var playlistPickerKind: LibraryPlaylistKind = .lyric
    var playlistEditorTargetID: UUID?

    var lyricEditorLaunch: LyricEditorLaunch?
    var isDisplayInfoSheetPresented = false
    var isSettingsSheetPresented = false
    var isAppTourPresented = false
    var isSimplePlayConnectionInfoPresented = false

    private(set) var bibleVersions: [BibleVersionManifest] = []
    var selectedBibleVersionID: UUID?
    var isBiblePresentationPresented = false
    var isBibleVersionImportPresented = false
    var bibleSearchQuery = ""
    private(set) var bibleSearchHints: [BibleSearchHint] = []
    var bibleReadingSession: BibleReadingSession?
    var docPresentationCue: DocPresentationCue?
    private(set) var loadedBibleIndex: BibleVersionIndex?
    private(set) var loadedBibleSearchIndex: BibleSearchIndex?
    private(set) var isSearchingBible = false
    private var bibleSearchTask: Task<Void, Never>?
    var bibleImportErrorMessage: String?
    var mediaImportErrorMessage: String?
    private(set) var isLoadingBibleIndex = false

    private(set) var simplePlayConnectionRefreshToken = 0

    var selectedPhotoItems: [PhotosPickerItem] = [] {
        didSet {
            Task { await importSelectedPhotos() }
        }
    }

    var selectedVideoItems: [PhotosPickerItem] = [] {
        didSet {
            Task { await importSelectedVideos() }
        }
    }

    let externalDisplayManager: ExternalDisplayManager
    private let simplePlaySync = LyricPlaySyncServer()
    private var airRevision = 0
    private var simplePlayConnectionMonitorTask: Task<Void, Never>?

    private let lyricRepository: LyricRepositoryProtocol
    private let mediaRepository: MediaRepositoryProtocol
    private let settingsRepository: SettingsRepositoryProtocol
    private let themeRepository: ThemeRepositoryProtocol
    private let playlistRepository: PlaylistRepositoryProtocol
    private let bibleVersionRepository: BibleVersionRepositoryProtocol

    init(
        lyricRepository: LyricRepositoryProtocol? = nil,
        mediaRepository: MediaRepositoryProtocol? = nil,
        settingsRepository: SettingsRepositoryProtocol? = nil,
        themeRepository: ThemeRepositoryProtocol? = nil,
        playlistRepository: PlaylistRepositoryProtocol? = nil,
        bibleVersionRepository: BibleVersionRepositoryProtocol? = nil,
        externalDisplayManager: ExternalDisplayManager? = nil
    ) {
        self.lyricRepository = lyricRepository ?? LyricRepository()
        self.mediaRepository = mediaRepository ?? MediaRepository()
        self.settingsRepository = settingsRepository ?? SettingsRepository()
        self.themeRepository = themeRepository ?? ThemeRepository()
        self.playlistRepository = playlistRepository ?? PlaylistRepository()
        self.bibleVersionRepository = bibleVersionRepository ?? BibleVersionRepository()
        self.externalDisplayManager = externalDisplayManager ?? ExternalDisplayManager()
        if let loaded = try? self.settingsRepository.load() {
            settings = loaded
        }
        AppLocalization.apply(preferredLanguageCode: settings.uiLanguageCode)
        self.videoPlayback.onDurationUpdate = { [weak self] duration in
            guard let self, let asset = selectedBackgroundAsset else { return }
            videoDurationByFileName[asset.fileName] = duration
        }
        self.youtubePlayback.onDurationUpdate = { [weak self] duration in
            guard let self, let asset = selectedBackgroundAsset, asset.isYouTubeLink else { return }
            videoDurationByFileName[asset.fileName] = duration
        }
    }

    var selectedLyric: LyricDocument? {
        guard let selectedLyricID else { return nil }
        return lyrics.first { $0.id == selectedLyricID }
    }

    var selectedSlide: LyricSlide? {
        guard let selectedSlideIndex, let lyric = selectedLyric else { return nil }
        let slides = resolvedSlides(for: lyric)
        guard slides.indices.contains(selectedSlideIndex) else { return nil }
        return slides[selectedSlideIndex]
    }

    var selectedLyricSlides: [LyricSlide] {
        guard let lyric = selectedLyric else { return [] }
        return resolvedSlides(for: lyric)
    }

    private var presentationLayoutCanvasSize: CGSize {
        PresentationLayout.resolvedCanvasSize(externalDisplayManager.presentationCanvasSize)
    }

    func resolvedSlides(for lyric: LyricDocument) -> [LyricSlide] {
        lyric.resolvedSlides(containerSize: presentationLayoutCanvasSize)
    }

    var selectedBackgroundAsset: MediaAsset? {
        guard let selectedBackgroundAssetID else { return nil }
        return mediaAsset(withID: selectedBackgroundAssetID)
    }

    var lyricsStorageDirectoryPath: String {
        lyricRepository.storageDirectoryURL.path
    }

    var presentationState: PresentationState {
        if let cue = docPresentationCue {
            let trimmed = cue.body.trimmingCharacters(in: .whitespacesAndNewlines)
            let hasText = !trimmed.isEmpty
            return PresentationState(
                showBackground: true,
                showLyrics: hasText,
                slideText: hasText ? trimmed : nil,
                lyricTitle: cue.title,
                background: cue.background ?? activePresentationBackground,
                slideStyle: settings.biblePresentation.style,
                slideAnimationProfile: settings.biblePresentation.animationProfile.transitionsOnly,
                wordFontSizeOverrides: [],
                slideID: nil,
                slidePresentationToken: slidePresentationToken,
                videoLoops: true,
                isVideoPlaying: true,
                videoStopToken: videoStopToken,
                bibleReferenceLabel: cue.reference.isEmpty ? nil : cue.reference,
                bibleVersionName: nil,
                isBiblePresentation: !cue.reference.isEmpty,
                usesLibraryVideoPlayer: cue.background?.kind != .video
            )
        }

        if let session = bibleReadingSession, let slide = session.previewSlide {
            let animationProfile = settings.biblePresentation.animationProfile.transitionsOnly
            return PresentationState(
                showBackground: showBackground,
                showLyrics: showLyrics,
                slideText: slide.text,
                lyricTitle: nil,
                background: activePresentationBackground,
                slideStyle: settings.biblePresentation.style,
                slideAnimationProfile: animationProfile,
                wordFontSizeOverrides: [],
                slideID: slide.id,
                slidePresentationToken: slidePresentationToken,
                videoLoops: resolvedVideoLoops,
                isVideoPlaying: hasControllableVideoBackgroundSelected ? isVideoPlaying : true,
                videoStopToken: videoStopToken,
                bibleReferenceLabel: slide.referenceLabel,
                bibleVersionName: session.versionName,
                isBiblePresentation: true
            )
        }

        let slide = selectedSlide
        let slideStyle = slide.flatMap { slide in
            selectedLyric.map { $0.styleProfile.resolvedStyle(for: slide) }
        }

        return PresentationState(
            showBackground: showBackground,
            showLyrics: showLyrics,
            slideText: slide.map { SlideTextMarkup.displayText(for: $0.text) },
            lyricTitle: selectedLyric?.title,
            background: activePresentationBackground,
            slideStyle: slideStyle,
            slideAnimationProfile: slide.flatMap { selectedSlide in
                selectedLyric.map { $0.styleProfile.resolvedAnimationProfile(for: selectedSlide) }
            },
            wordFontSizeOverrides: slide?.wordFontSizeOverrides ?? [],
            typographyDirection: slide?.typographyDirection,
            slideID: slide?.id,
            slidePresentationToken: slidePresentationToken,
            videoLoops: resolvedVideoLoops,
            isVideoPlaying: hasControllableVideoBackgroundSelected ? isVideoPlaying : true,
            videoStopToken: videoStopToken
        )
    }

    /// Changes only when the lyric or verse on screen changes.
    var airSignature: String {
        let state = presentationState
        return [
            state.showLyrics ? "1" : "0",
            state.isBiblePresentation ? "1" : "0",
            state.slideID?.uuidString ?? "",
            String(state.slidePresentationToken),
            state.slideText ?? "",
            state.lyricTitle ?? "",
            state.bibleReferenceLabel ?? "",
            state.bibleVersionName ?? ""
        ].joined(separator: "\u{1}")
    }

    func startAirService() {
        publishAirFrame()
    }

    func publishAirFrame() {
        let state = presentationState
        let text = state.slideText?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let showing = state.showLyrics && !text.isEmpty
        airRevision += 1
        let reference: String
        if state.isBiblePresentation {
            let label = state.bibleReferenceLabel?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            let version = state.bibleVersionName?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
            if label.isEmpty {
                reference = version
            } else if version.isEmpty {
                reference = label
            } else {
                reference = "\(label) · \(version)"
            }
        } else {
            reference = ""
        }
        simplePlaySync.publishAir(
            LyricAirSnapshot(
                revision: airRevision,
                active: true,
                content: showing ? (state.isBiblePresentation ? "bible" : "lyric") : "clear",
                title: state.isBiblePresentation ? reference : (state.lyricTitle ?? ""),
                reference: reference,
                body: showing ? text : ""
            )
        )
    }

    var activePresentationBackground: PresentationBackground? {
        guard let asset = resolvedPresentationBackgroundAsset else { return nil }

        if asset.isYouTubeLink,
           let sourceURL = mediaRepository.youtubeLinkURL(for: asset),
           let videoID = YouTubeLinkParser.videoID(from: sourceURL) {
            return PresentationBackground(
                url: sourceURL,
                kind: .video,
                youtubeVideoID: videoID
            )
        }

        return PresentationBackground(
            url: mediaRepository.fileURL(for: asset),
            kind: asset.kind
        )
    }

    func loadInitialData() {
        settings = (try? settingsRepository.load()) ?? .default
        AppLocalization.apply(preferredLanguageCode: settings.uiLanguageCode)

        do {
            lyrics = try lyricRepository.loadAll()
            imageAssets = try mediaRepository.loadAll(kind: .image)
            videoAssets = try mediaRepository.loadAll(kind: .video)
        } catch {
            lyrics = []
            imageAssets = []
            videoAssets = []
        }

        let allMedia = imageAssets + videoAssets
        lyrics = lyrics.map { lyric in
            var updated = lyric
            if !updated.proPresenterReferencedMediaNames.isEmpty {
                updated.proPresenterReferencedMediaNames = ProPresenterPresentationParser.sanitizeReferencedMediaNames(
                    updated.proPresenterReferencedMediaNames,
                    catalogLabels: allMedia.map(\.listLabel)
                )
                ProPresenterMediaLinking.relinkStoredReferences(in: &updated, media: allMedia)
            } else if updated.attachedMediaAssetIDs.isEmpty {
                updated.refreshAttachedMediaAssetIDs()
            }
            var migratedImports = false
            for index in updated.storedSlides.indices {
                if updated.storedSlides[index].importedBackgroundMediaAssetID == nil,
                   let id = updated.storedSlides[index].backgroundMediaAssetID {
                    updated.storedSlides[index].importedBackgroundMediaAssetID = id
                    migratedImports = true
                }
            }
            if updated.importedDefaultBackgroundMediaAssetID == nil,
               let defaultID = updated.defaultBackgroundMediaAssetID {
                updated.importedDefaultBackgroundMediaAssetID = defaultID
                migratedImports = true
            }
            let needsSave = updated.attachedMediaAssetIDs != lyric.attachedMediaAssetIDs
                || updated.defaultBackgroundMediaAssetID != lyric.defaultBackgroundMediaAssetID
                || updated.storedSlides != lyric.storedSlides
                || updated.proPresenterReferencedMediaNames != lyric.proPresenterReferencedMediaNames
                || migratedImports
            if needsSave {
                try? lyricRepository.save(updated)
            }
            return updated
        }

        if lyrics.isEmpty {
            seedSampleLyricsIfNeeded()
        }

        loadThemes()
        loadPlaylists()
        loadBibleVersions()
        Task { await preloadVideoDurations() }
        Task { await refreshYouTubeTitlesIfNeeded() }
    }

    func loadPlaylists() {
        playlists = (try? playlistRepository.loadAll()) ?? []
    }

    func playlists(for kind: LibraryPlaylistKind) -> [LibraryPlaylist] {
        playlists.filter { $0.kind == kind }
    }

    func selectedPlaylistID(for kind: LibraryPlaylistKind) -> UUID? {
        switch kind {
        case .lyric: selectedLyricPlaylistID
        case .image: selectedImagePlaylistID
        case .video: selectedVideoPlaylistID
        }
    }

    func selectedPlaylist(for kind: LibraryPlaylistKind) -> LibraryPlaylist? {
        guard let id = selectedPlaylistID(for: kind) else { return nil }
        return playlists.first { $0.id == id }
    }

    func selectPlaylist(_ playlist: LibraryPlaylist) {
        selectPlaylist(for: playlist.kind, id: playlist.id)
    }

    func clearPlaylistSelection(for kind: LibraryPlaylistKind) {
        switch kind {
        case .lyric: selectedLyricPlaylistID = nil
        case .image: selectedImagePlaylistID = nil
        case .video: selectedVideoPlaylistID = nil
        }
    }

    func presentPlaylistPicker(for kind: LibraryPlaylistKind) {
        playlistPickerKind = kind
        isPlaylistPickerPresented = true
    }

    func presentPlaylistEditor(for playlist: LibraryPlaylist?) {
        if let playlist {
            playlistEditorTargetID = playlist.id
        } else {
            playlistEditorTargetID = nil
        }
        isPlaylistEditorPresented = true
    }

    @discardableResult
    func createPlaylist(name: String, kind: LibraryPlaylistKind) -> LibraryPlaylist? {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }

        let playlist = LibraryPlaylist(name: trimmed, kind: kind)
        try? playlistRepository.save(playlist)
        loadPlaylists()
        selectPlaylist(for: kind, id: playlist.id)
        return playlist
    }

    func renamePlaylist(_ playlist: LibraryPlaylist, to name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        var updated = playlist
        updated.name = trimmed
        updated.updatedAt = .now
        try? playlistRepository.save(updated)
        loadPlaylists()
    }

    func deletePlaylist(_ playlist: LibraryPlaylist) {
        try? playlistRepository.delete(playlist)
        loadPlaylists()

        if selectedPlaylistID(for: playlist.kind) == playlist.id {
            clearPlaylistSelection(for: playlist.kind)
        }
    }

    func addItems(to playlistID: UUID, itemIDs: [UUID]) {
        guard var playlist = playlists.first(where: { $0.id == playlistID }) else { return }

        for itemID in itemIDs where !playlist.itemIDs.contains(itemID) {
            playlist.itemIDs.append(itemID)
        }

        playlist.updatedAt = .now
        try? playlistRepository.save(playlist)
        loadPlaylists()
    }

    func removeItem(from playlistID: UUID, itemID: UUID) {
        guard var playlist = playlists.first(where: { $0.id == playlistID }) else { return }
        playlist.itemIDs.removeAll { $0 == itemID }
        playlist.updatedAt = .now
        try? playlistRepository.save(playlist)
        loadPlaylists()
    }

    func reorderPlaylistItems(in playlistID: UUID, itemIDs: [UUID]) {
        guard var playlist = playlists.first(where: { $0.id == playlistID }) else { return }
        playlist.itemIDs = itemIDs
        playlist.updatedAt = .now
        try? playlistRepository.save(playlist)
        loadPlaylists()
    }

    func savePlaylist(id: UUID?, name: String, kind: LibraryPlaylistKind, itemIDs: [UUID]) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if let id, var playlist = playlists.first(where: { $0.id == id }) {
            playlist.name = trimmed
            playlist.itemIDs = itemIDs
            playlist.updatedAt = .now
            try? playlistRepository.save(playlist)
        } else {
            var playlist = LibraryPlaylist(name: trimmed, kind: kind, itemIDs: itemIDs)
            try? playlistRepository.save(playlist)
            selectPlaylist(for: kind, id: playlist.id)
        }

        loadPlaylists()
    }

    struct ProPresenterImportSummary: Sendable {
        let playlistName: String
        let createdLyricsCount: Int
        let matchedExistingCount: Int
        let importedMediaCount: Int
        let matchedExistingMediaCount: Int
        let skippedCount: Int
    }

    @discardableResult
    func importProPresenterPlaylist(
        from archiveURL: URL,
        includeMedia: Bool = false,
        importAllArchiveMedia: Bool = false,
        progress: (@Sendable (ProPresenterImportProgress) -> Void)? = nil
    ) async throws -> ProPresenterImportSummary {
        let accessed = archiveURL.startAccessingSecurityScopedResource()
        defer {
            if accessed {
                archiveURL.stopAccessingSecurityScopedResource()
            }
        }

        let lyricsSnapshot = lyrics
        let mediaSnapshot = imageAssets + videoAssets
        let repository = mediaRepository
        let options = ProPresenterImportOptions(
            includeMedia: includeMedia,
            importAllArchiveMedia: importAllArchiveMedia
        )

        let result = try await Task.detached(priority: .userInitiated) {
            try ProPresenterPlaylistImporter.import(
                archiveURL: archiveURL,
                existingLyrics: lyricsSnapshot,
                existingMedia: mediaSnapshot,
                mediaRepository: repository,
                options: options,
                progress: progress
            )
        }.value

        for lyric in result.createdLyrics + result.updatedLyrics {
            try lyricRepository.save(lyric)
            if let index = lyrics.firstIndex(where: { $0.id == lyric.id }) {
                lyrics[index] = lyric
            } else {
                lyrics.insert(lyric, at: 0)
            }
        }

        for asset in result.importedMedia {
            if imageAssets.contains(where: { $0.id == asset.id }) ||
                videoAssets.contains(where: { $0.id == asset.id }) {
                continue
            }
            switch asset.kind {
            case .image: imageAssets.insert(asset, at: 0)
            case .video: videoAssets.insert(asset, at: 0)
            }
        }

        try playlistRepository.save(result.playlist)
        loadPlaylists()
        selectPlaylist(for: .lyric, id: result.playlist.id)

        return ProPresenterImportSummary(
            playlistName: result.playlistName,
            createdLyricsCount: result.createdLyrics.count,
            matchedExistingCount: result.matchedExistingCount,
            importedMediaCount: result.importedMedia.count,
            matchedExistingMediaCount: result.matchedExistingMediaCount,
            skippedCount: result.skippedItems.count
        )
    }

    func removeItemFromAllPlaylists(itemID: UUID, kind: LibraryPlaylistKind) {
        for playlist in playlists where playlist.kind == kind && playlist.itemIDs.contains(itemID) {
            removeItem(from: playlist.id, itemID: itemID)
        }
    }

    func filteredLyrics(searchText: String, playlistID: UUID?) -> [LyricDocument] {
        var results = lyrics

        if let playlistID,
           let playlist = playlists.first(where: { $0.id == playlistID }) {
            let allowed = Set(playlist.itemIDs)
            results = results.filter { allowed.contains($0.id) }
        }

        guard !LibrarySearch.normalize(searchText).isEmpty else {
            return results
        }

        return results.filter { $0.matchesSearch(searchText) }
    }

    func filteredMediaAssets(kind: MediaAssetKind, searchText: String, playlistID: UUID?) -> [MediaAsset] {
        let source = kind == .image ? imageAssets : videoAssets
        var results = source

        if let playlistID,
           let playlist = playlists.first(where: { $0.id == playlistID }) {
            let allowed = Set(playlist.itemIDs)
            results = results.filter { allowed.contains($0.id) }
        } else {
            let lyricScope = activeLyricMediaScopeIDs()
            if !lyricScope.isEmpty {
                results = results.filter { lyricScope.contains($0.id) }
            }
        }

        guard !LibrarySearch.normalize(searchText).isEmpty else {
            return results
        }

        return results.filter { $0.matchesSearch(searchText) }
    }

    /// Media asset IDs linked to lyrics in the active lyric playlist, or the selected lyric.
    func activeLyricMediaScopeIDs() -> Set<UUID> {
        if let playlistID = selectedLyricPlaylistID,
           let playlist = playlists.first(where: { $0.id == playlistID }), playlist.kind == .lyric {
            return mediaAssetIDsLinkedToLyrics(inPlaylist: playlistID)
        }

        if let selectedLyricID,
           let lyric = lyrics.first(where: { $0.id == selectedLyricID }) {
            return Set(lyric.resolvedAttachedMediaAssetIDs)
        }

        return []
    }

    func mediaAssetIDsLinkedToLyrics(inPlaylist playlistID: UUID) -> Set<UUID> {
        guard let playlist = playlists.first(where: { $0.id == playlistID }), playlist.kind == .lyric else {
            return []
        }
        let allowedLyrics = Set(playlist.itemIDs)
        var ids = Set<UUID>()
        for lyric in lyrics where allowedLyrics.contains(lyric.id) {
            ids.formUnion(lyric.resolvedAttachedMediaAssetIDs)
        }
        return ids
    }

    func lyricTitles(usingMediaAssetID assetID: UUID, limit: Int = 3) -> [String] {
        let titles = lyrics
            .filter { $0.resolvedAttachedMediaAssetIDs.contains(assetID) }
            .map(\.title)
        if titles.count <= limit {
            return titles
        }
        return Array(titles.prefix(limit))
    }

    func mediaUsageSubtitle(for asset: MediaAsset) -> String? {
        let titles = lyrics.filter { $0.resolvedAttachedMediaAssetIDs.contains(asset.id) }.map(\.title)
        guard !titles.isEmpty else { return nil }
        if titles.count == 1 {
            return "Used in: \(titles[0])"
        }
        if titles.count == 2 {
            return "Used in: \(titles[0]), \(titles[1])"
        }
        return "Used in: \(titles[0]) +\(titles.count - 1) more"
    }

    var activeLyricMediaScopeDescription: String? {
        if let playlistID = selectedLyricPlaylistID,
           let playlist = playlists.first(where: { $0.id == playlistID }), playlist.kind == .lyric {
            let scope = mediaAssetIDsLinkedToLyrics(inPlaylist: playlistID)
            guard !scope.isEmpty else {
                return "Playlist “\(playlist.name)” has no linked backgrounds yet."
            }
            return "Showing \(scope.count) file(s) linked to playlist “\(playlist.name)”."
        }

        if let selectedLyricID,
           let lyric = lyrics.first(where: { $0.id == selectedLyricID }),
           lyric.hasAttachedMedia {
            return "Showing \(lyric.attachedMediaCount) file(s) linked to “\(lyric.title)”."
        }

        return nil
    }

    func playlistItemLabel(for itemID: UUID, kind: LibraryPlaylistKind) -> String {
        switch kind {
        case .lyric:
            lyrics.first { $0.id == itemID }?.title ?? "Unknown lyric"
        case .image:
            imageAssets.first { $0.id == itemID }?.listLabel ?? "Unknown image"
        case .video:
            videoAssets.first { $0.id == itemID }?.listLabel ?? "Unknown video"
        }
    }

    func playlistItemMatchesSearch(_ itemID: UUID, kind: LibraryPlaylistKind, query: String) -> Bool {
        guard !LibrarySearch.normalize(query).isEmpty else { return true }

        switch kind {
        case .lyric:
            guard let lyric = lyrics.first(where: { $0.id == itemID }) else { return false }
            return lyric.matchesSearch(query)
        case .image:
            guard let asset = imageAssets.first(where: { $0.id == itemID }) else { return false }
            return asset.matchesSearch(query)
        case .video:
            guard let asset = videoAssets.first(where: { $0.id == itemID }) else { return false }
            return asset.matchesSearch(query)
        }
    }

    func mediaAsset(for itemID: UUID, kind: LibraryPlaylistKind) -> MediaAsset? {
        switch kind {
        case .lyric: nil
        case .image: imageAssets.first { $0.id == itemID }
        case .video: videoAssets.first { $0.id == itemID }
        }
    }

    func mediaFileURL(for itemID: UUID, kind: LibraryPlaylistKind) -> URL? {
        guard let asset = mediaAsset(for: itemID, kind: kind) else { return nil }
        return mediaRepository.fileURL(for: asset)
    }

    func fileURL(for asset: MediaAsset) -> URL {
        mediaRepository.fileURL(for: asset)
    }

    private func selectPlaylist(for kind: LibraryPlaylistKind, id: UUID) {
        switch kind {
        case .lyric: selectedLyricPlaylistID = id
        case .image: selectedImagePlaylistID = id
        case .video: selectedVideoPlaylistID = id
        }
    }

    func loadThemes() {
        themes = (try? themeRepository.loadAll()) ?? []
    }

    func saveTheme(name: String, style: SlideTextStyle) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if let existingIndex = themes.firstIndex(where: { $0.name == trimmed }) {
            var existing = themes[existingIndex]
            existing.style = style
            existing.updatedAt = .now
            try? themeRepository.save(existing)
        } else {
            let theme = LyricTheme(name: trimmed, style: style)
            try? themeRepository.save(theme)
        }

        loadThemes()
    }

    func deleteTheme(_ theme: LyricTheme) {
        try? themeRepository.delete(theme)
        loadThemes()
    }

    func saveSettings() {
        if let code = settings.uiLanguageCode, AppLocale(rawValue: code) == nil {
            settings.uiLanguageCode = nil
        }
        let previousLanguage = AppLocalization.preferredLanguageCode
        AppLocalization.apply(preferredLanguageCode: settings.uiLanguageCode)
        try? settingsRepository.save(settings)
        if previousLanguage != AppLocalization.preferredLanguageCode {
            languageRevision += 1
            refreshBibleSlidesIfNeeded()
        }
    }

    func resetSettings() {
        settings = .default
        saveSettings()
    }

    func selectLyric(_ lyric: LyricDocument) {
        clearBibleReadingSession()
        selectedLyricID = lyric.id
        selectedSlideIndex = nil
        showLyrics = false
        repairLyricMediaLinksIfNeeded(lyricID: lyric.id)
    }

    func deleteAllLyrics() {
        let snapshot = lyrics
        for lyric in snapshot {
            deleteLyric(lyric)
        }
    }

    func mediaAsset(withID id: UUID) -> MediaAsset? {
        imageAssets.first { $0.id == id } ?? videoAssets.first { $0.id == id }
    }

    func mediaAssets(for lyric: LyricDocument) -> [MediaAsset] {
        workspaceMediaBundle(for: lyric).resolved
    }

    func workspaceMediaBundle(for lyric: LyricDocument) -> WorkspaceMediaBundle {
        let catalog = imageAssets + videoAssets
        let fileMap = ProPresenterMediaLinking.fileNameMap(from: catalog)
        var orderedIDs: [UUID] = []
        var seen = Set<UUID>()

        func append(_ id: UUID?) {
            guard let id, seen.insert(id).inserted else { return }
            orderedIDs.append(id)
        }

        for id in lyric.resolvedAttachedMediaAssetIDs {
            append(id)
        }
        for name in lyric.proPresenterReferencedMediaNames {
            if let id = ProPresenterMediaLinking.resolveAssetID(for: name, in: catalog) {
                append(id)
            } else if let id = ProPresenterMediaLinking.resolveAssetID(for: name, fileMap: fileMap) {
                append(id)
            }
        }

        for asset in catalog {
            guard lyric.proPresenterReferencedMediaNames.contains(where: {
                ProPresenterMediaLinking.labelsMatch(referencedName: $0, asset: asset)
            }) else { continue }
            append(asset.id)
        }

        if LibrarySearch.matches("bienvenido", in: lyric.title) {
            for asset in catalog where asset.kind == .video {
                let label = asset.listLabel.uppercased()
                if label.contains("COALO"), label.contains("OPENER") {
                    append(asset.id)
                }
            }
        }

        var assets = orderedIDs.compactMap { mediaAsset(withID: $0) }
        if assets.isEmpty {
            assets = ProPresenterMediaLinking.guessMedia(for: lyric, in: catalog)
        }

        let cleanedNames = ProPresenterPresentationParser.sanitizeReferencedMediaNames(
            lyric.proPresenterReferencedMediaNames,
            catalogLabels: catalog.map(\.listLabel)
        )

        return WorkspaceMediaBundle(resolved: assets, unresolvedLabels: [], referencedLabels: cleanedNames)
    }

    func repairLyricMediaLinksIfNeeded(lyricID: UUID) {
        guard let index = lyrics.firstIndex(where: { $0.id == lyricID }) else { return }
        var lyric = lyrics[index]
        let catalog = imageAssets + videoAssets
        guard !catalog.isEmpty else { return }

        let before = lyric.attachedMediaAssetIDs
        if !lyric.proPresenterReferencedMediaNames.isEmpty {
            lyric.rebuildAttachedMediaAssetIDs(using: ProPresenterMediaLinking.fileNameMap(from: catalog))
        }
        let after = lyric.attachedMediaAssetIDs
        guard before != after else { return }
        persistLyric(lyric)
    }

    func mediaAsset(for slide: LyricSlide, lyric: LyricDocument?) -> MediaAsset? {
        if let id = slide.backgroundMediaAssetID, let asset = mediaAsset(withID: id) {
            return asset
        }
        if let id = lyric?.defaultBackgroundMediaAssetID, let asset = mediaAsset(withID: id) {
            return asset
        }
        return nil
    }

    func presentationBackground(for slide: LyricSlide, lyric: LyricDocument?) -> PresentationBackground? {
        guard let asset = mediaAsset(for: slide, lyric: lyric) else { return nil }

        if asset.isYouTubeLink,
           let sourceURL = mediaRepository.youtubeLinkURL(for: asset),
           let videoID = YouTubeLinkParser.videoID(from: sourceURL) {
            return PresentationBackground(url: sourceURL, kind: .video, youtubeVideoID: videoID)
        }

        return PresentationBackground(url: mediaRepository.fileURL(for: asset), kind: asset.kind)
    }

    func isSlideBackgroundSelected(_ slide: LyricSlide, lyric: LyricDocument?) -> Bool {
        guard let asset = mediaAsset(for: slide, lyric: lyric) else { return false }
        return selectedBackgroundAssetID == asset.id
    }

    var resolvedPresentationBackgroundAsset: MediaAsset? {
        switch presentationBackgroundPreference {
        case .manual(let assetID):
            return mediaAsset(withID: assetID)
        case .followSlideCue, .none:
            return selectedBackgroundAsset
        }
    }

    private var slideCueBackgroundAsset: MediaAsset? {
        guard let slide = selectedSlide, let lyric = selectedLyric else { return nil }
        if let assetID = slide.backgroundMediaAssetID, let asset = mediaAsset(withID: assetID) {
            return asset
        }
        if let assetID = lyric.defaultBackgroundMediaAssetID, let asset = mediaAsset(withID: assetID) {
            return asset
        }
        return nil
    }

    var slideCueBackgroundAssetID: UUID? {
        guard let slide = selectedSlide, let lyric = selectedLyric else { return nil }
        return slide.backgroundMediaAssetID ?? lyric.defaultBackgroundMediaAssetID
    }

    var isUsingManualBackgroundOverride: Bool {
        switch presentationBackgroundPreference {
        case .manual:
            return true
        case .followSlideCue, .none:
            return selectedBackgroundAssetID != nil
        }
    }

    var canRestoreSlideBackgroundCue: Bool {
        slideCueBackgroundAssetID != nil
    }

    var canRestoreImportedSlideBackground: Bool {
        guard let slide = selectedSlide else { return false }
        guard let imported = slide.importedBackgroundMediaAssetID else { return false }
        return slide.backgroundMediaAssetID != imported
    }

    func restoreSlideBackgroundCue() {
        presentationBackgroundPreference = .followSlideCue
        applyBackgroundCueForCurrentSlide()
    }

    func restoreImportedBackgroundForCurrentSlide() {
        guard var lyric = selectedLyric,
              let slideIndex = selectedSlideIndex,
              let storedIndex = lyric.storedSlides.firstIndex(where: { $0.order == slideIndex }),
              let imported = lyric.storedSlides[storedIndex].importedBackgroundMediaAssetID else {
            restoreSlideBackgroundCue()
            return
        }

        lyric.storedSlides[storedIndex].backgroundMediaAssetID = imported
        lyric.refreshAttachedMediaAssetIDs()
        persistLyric(lyric)

        presentationBackgroundPreference = .followSlideCue
        activateBackgroundAsset(withID: imported, preference: .followSlideCue)
    }

    func assignBackgroundToSelectedSlide(_ asset: MediaAsset) {
        guard var lyric = selectedLyric,
              let slideIndex = selectedSlideIndex,
              let storedIndex = lyric.storedSlides.firstIndex(where: { $0.order == slideIndex }) else {
            selectBackgroundMedia(asset)
            return
        }

        lyric.storedSlides[storedIndex].backgroundMediaAssetID = asset.id
        lyric.refreshAttachedMediaAssetIDs()
        persistLyric(lyric)

        presentationBackgroundPreference = .followSlideCue
        activateBackgroundAsset(withID: asset.id, preference: .followSlideCue)
    }

    func assignDefaultBackgroundToSelectedLyric(_ asset: MediaAsset) {
        guard var lyric = selectedLyric else {
            selectBackgroundMedia(asset)
            return
        }

        lyric.defaultBackgroundMediaAssetID = asset.id
        lyric.refreshAttachedMediaAssetIDs()
        persistLyric(lyric)

        presentationBackgroundPreference = .followSlideCue
        activateBackgroundAsset(withID: asset.id, preference: .followSlideCue)
    }

    private func persistLyric(_ lyric: LyricDocument) {
        do {
            try lyricRepository.save(lyric)
            if let index = lyrics.firstIndex(where: { $0.id == lyric.id }) {
                lyrics[index] = lyric
            }
        } catch {
            return
        }
    }

    private func applyBackgroundCueForCurrentSlide() {
        guard let assetID = slideCueBackgroundAssetID else { return }
        activateBackgroundAsset(withID: assetID, preference: .followSlideCue)
    }

    func deleteLyric(_ lyric: LyricDocument) {
        do {
            try lyricRepository.delete(lyric)
        } catch {
            return
        }

        lyrics.removeAll { $0.id == lyric.id }
        removeItemFromAllPlaylists(itemID: lyric.id, kind: .lyric)

        if selectedLyricID == lyric.id {
            if let next = lyrics.first {
                selectLyric(next)
            } else {
                selectedLyricID = nil
                selectedSlideIndex = nil
                showLyrics = false
            }
        }
    }

    func selectSlide(_ slide: LyricSlide) {
        clearBibleReadingSession()
        let isReselect = selectedSlideIndex == slide.index
        selectedSlideIndex = slide.index
        if isReselect {
            slidePresentationToken += 1
        }
        showLyrics = true
    }

    func selectBackgroundMedia(_ asset: MediaAsset) {
        selectBackgroundMedia(withID: asset.id)
    }

    func selectBackgroundMedia(withID id: UUID) {
        activateBackgroundAsset(withID: id, preference: .manual(assetID: id))
    }

    private func activateBackgroundAsset(withID id: UUID, preference: PresentationBackgroundPreference) {
        let previousID = selectedBackgroundAssetID
        let previousPreference = presentationBackgroundPreference

        presentationBackgroundPreference = preference
        selectedBackgroundAssetID = id
        showBackground = true

        if previousID == id, previousPreference == preference {
            return
        }

        cancelVideoControlsReveal()
        showsVideoPlaybackControls = false
        syncVideoPlaybackProgressPublishing()

        if previousID == id {
            return
        }

        resetVideoPlaybackState()

        guard let asset = mediaAsset(withID: id) else {
            videoPlayback.teardown()
            return
        }

        if asset.kind == .video, !asset.isYouTubeLink {
            videoPlaybackMode = .loop
            isVideoPlaying = true

            Task { @MainActor in
                loadSelectedVideoBackground(asset)
                scheduleVideoControlsReveal()
            }
        } else if asset.isYouTubeLink {
            videoPlaybackMode = .loop
            isVideoPlaying = true
            videoPlayback.teardown()
            youtubePlayback.resetProgress()

            Task { @MainActor in
                scheduleVideoControlsReveal()
                await refreshYouTubeTitleIfNeeded(for: asset)
            }
        } else {
            videoPlayback.teardown()
        }
    }

    func addYouTubeBackground(from link: String) {
        let trimmed = link.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let url = YouTubeLinkParser.normalizedURL(from: trimmed),
              YouTubeLinkParser.videoID(from: url) != nil else { return }

        do {
            let asset = try mediaRepository.importYouTubeLink(url, displayName: nil)
            videoAssets.insert(asset, at: 0)
            selectBackgroundMedia(asset)

            Task {
                await refreshYouTubeTitleIfNeeded(for: asset)
            }
        } catch {
            return
        }
    }

    private func resetVideoPlaybackState() {
        videoPlayback.teardown()
        youtubePlayback.resetProgress()
    }

    private func cancelVideoControlsReveal() {
        videoControlsRevealTask?.cancel()
        videoControlsRevealTask = nil
    }

    private func scheduleVideoControlsReveal() {
        cancelVideoControlsReveal()

        videoControlsRevealTask = Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(VideoControlsReveal.delayMilliseconds))
            guard !Task.isCancelled else { return }
            guard hasControllableVideoBackgroundSelected, showBackground else { return }

            withAnimation(GlassMorphAnimation.standard) {
                showsVideoPlaybackControls = true
            }
            syncVideoPlaybackProgressPublishing()
        }
    }

    private func syncVideoPlaybackProgressPublishing() {
        let publish = showsVideoPlaybackControls
        videoPlayback.publishesProgressToUI = publish
        youtubePlayback.publishesProgressToUI = publish
    }

    private func loadSelectedVideoBackground(_ asset: MediaAsset) {
        let url = videoURL(for: asset)
        videoPlayback.loops = videoPlaybackMode.loopsVideo
        videoPlayback.isPlaying = isVideoPlaying
        videoPlayback.isMuted = false
        videoPlayback.load(url: url)
    }

    private func syncVideoPlaybackSettings() {
        if hasVideoBackgroundSelected {
            videoPlayback.loops = videoPlaybackMode.loopsVideo
            videoPlayback.isPlaying = isVideoPlaying
            videoPlayback.applyPlaybackSettings()
        }
        refreshExternalPresentation()
    }

    func presentNewLyricEditor() {
        lyricEditorLaunch = LyricEditorLaunch(existingLyricID: nil)
    }

    func presentLyricEditor(for lyric: LyricDocument) {
        lyricEditorLaunch = LyricEditorLaunch(existingLyricID: lyric.id)
    }

    func dismissLyricEditor() {
        lyricEditorLaunch = nil
    }

    func saveLyric(
        id: UUID?,
        title: String,
        slides: [LyricSlide],
        styleProfile: LyricStyleProfile,
        language: LyricLanguage,
        rawContent: String,
        sourceSections: [LyricSectionSource] = []
    ) {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty, !slides.isEmpty else { return }

        let canonicalSections = {
            let base = sourceSections.isEmpty
                ? LyricImportParser.parseSections(rawContent).sections
                : sourceSections
            guard !slides.isEmpty, !base.isEmpty else { return base }
            return LyricSlideMetadataPreservation.syncSections(from: slides, into: base)
        }()
        let canonicalContent = canonicalSections.isEmpty
            ? rawContent
            : LyricImportParser.rawText(from: canonicalSections, language: language)

        let normalizedSlides = slides.enumerated().map { index, slide in
            var normalized = slide
            normalized.order = index
            return normalized
        }
        let taggedSlides = LyricSlideMetadataPreservation.applySectionTags(
            from: canonicalSections,
            to: normalizedSlides
        )

        var lyric = LyricDocument(
            id: id ?? UUID(),
            title: trimmedTitle,
            content: canonicalContent,
            storedSlides: taggedSlides,
            sourceSections: canonicalSections,
            styleProfile: styleProfile,
            language: language
        )
        if let id,
           let existing = lyrics.first(where: { $0.id == id }) {
            lyric.defaultBackgroundMediaAssetID = existing.defaultBackgroundMediaAssetID
        }
        lyric.refreshAttachedMediaAssetIDs()

        do {
            try lyricRepository.save(lyric)
            let preservedSlideIndex = id == selectedLyricID ? selectedSlideIndex : nil
            if let existingIndex = lyrics.firstIndex(where: { $0.id == lyric.id }) {
                lyrics[existingIndex] = lyric
            } else {
                lyrics.insert(lyric, at: 0)
            }

            selectedLyricID = lyric.id
            let resolved = resolvedSlides(for: lyric)
            if let preservedSlideIndex, resolved.indices.contains(preservedSlideIndex) {
                selectedSlideIndex = preservedSlideIndex
                showLyrics = true
                slidePresentationToken += 1
            } else if let first = resolved.first {
                selectedSlideIndex = first.index
                showLyrics = true
            } else {
                selectedSlideIndex = nil
                showLyrics = false
            }
        } catch {
            return
        }
    }

    func importLyricsFromClipboard(styleProfile: LyricStyleProfile = .default) throws -> LyricImportResult {
        let text = try LyricClipboardImporter.readText()
        return LyricImportParser.parse(text, styleProfile: styleProfile)
    }

    func createLyric(title: String, content: String) {
        let parsed = LyricImportParser.parse(content)
        saveLyric(
            id: nil,
            title: parsed.title ?? title,
            slides: parsed.slides,
            styleProfile: .default,
            language: parsed.language,
            rawContent: LyricImportParser.rawText(from: parsed.sections, language: parsed.language),
            sourceSections: parsed.sections
        )
    }

    func clearAll() {
        cancelVideoControlsReveal()
        withAnimation(GlassMorphAnimation.standard) {
            presentationBackgroundPreference = .none
            selectedBackgroundAssetID = nil
            showBackground = true
            selectedSlideIndex = nil
            showLyrics = false
            showsVideoPlaybackControls = false
            resetVideoPlaybackState()
            clearBibleReadingSession()
        }
        syncVideoPlaybackProgressPublishing()
    }

    func clearBackground() {
        cancelVideoControlsReveal()
        withAnimation(GlassMorphAnimation.standard) {
            presentationBackgroundPreference = .none
            selectedBackgroundAssetID = nil
            showBackground = true
            showsVideoPlaybackControls = false
            resetVideoPlaybackState()
        }
        syncVideoPlaybackProgressPublishing()
    }

    func clearLyrics() {
        selectedSlideIndex = nil
        showLyrics = false
        clearBibleReadingSession()
    }

    var hasCustomBackgroundSelected: Bool {
        selectedBackgroundAssetID != nil
    }

    var hasVideoBackgroundSelected: Bool {
        guard let asset = selectedBackgroundAsset else { return false }
        return asset.kind == .video && !asset.isYouTubeLink
    }

    var hasYouTubeBackgroundSelected: Bool {
        selectedBackgroundAsset?.isYouTubeLink == true
    }

    var hasControllableVideoBackgroundSelected: Bool {
        hasVideoBackgroundSelected || hasYouTubeBackgroundSelected
    }

    private var resolvedVideoLoops: Bool {
        if hasYouTubeBackgroundSelected {
            return false
        }
        return hasControllableVideoBackgroundSelected ? videoPlaybackMode.loopsVideo : true
    }

    func toggleVideoPlaybackMode() {
        guard !hasYouTubeBackgroundSelected else { return }
        videoPlaybackMode = videoPlaybackMode.toggled
        syncVideoPlaybackSettings()
    }

    func toggleVideoPlayback() {
        isVideoPlaying.toggle()
        syncVideoPlaybackSettings()
    }

    func stopVideo() {
        isVideoPlaying = false
        if hasVideoBackgroundSelected {
            videoPlayback.stop()
        }
        if hasYouTubeBackgroundSelected {
            videoStopToken += 1
        }
        syncVideoPlaybackSettings()
    }

    func seekVideo(to time: TimeInterval) {
        if hasYouTubeBackgroundSelected {
            youtubePlayback.requestSeek(to: time)
            return
        }

        let clamped = max(0, min(time, max(videoPlayback.duration, 0)))
        videoPlayback.seek(to: clamped)
    }

    func videoDuration(for asset: MediaAsset) -> TimeInterval? {
        videoDurationByFileName[asset.fileName]
    }

    func videoDurationLabel(for asset: MediaAsset) -> String? {
        guard let duration = videoDuration(for: asset) else { return nil }
        return VideoDurationFormatter.string(for: duration)
    }

    func ensureVideoDuration(for asset: MediaAsset) async {
        if asset.isYouTubeLink {
            await refreshYouTubeTitleIfNeeded(for: asset)
            return
        }

        guard asset.kind == .video, videoDuration(for: asset) == nil else { return }

        let url = videoURL(for: asset)
        if let duration = await VideoAssetMetadataLoader.loadDuration(from: url) {
            videoDurationByFileName[asset.fileName] = duration
        }
    }

    private func refreshYouTubeTitlesIfNeeded() async {
        for asset in videoAssets where asset.isYouTubeLink {
            await refreshYouTubeTitleIfNeeded(for: asset)
        }
    }

    private func refreshYouTubeTitleIfNeeded(for asset: MediaAsset) async {
        guard asset.isYouTubeLink, shouldRefreshYouTubeTitle(asset) else { return }
        guard let url = mediaRepository.youtubeLinkURL(for: asset) else { return }
        guard let title = await YouTubeMetadataLoader.fetchTitle(for: url) else { return }
        applyYouTubeTitle(title, to: asset)
    }

    private func shouldRefreshYouTubeTitle(_ asset: MediaAsset) -> Bool {
        guard asset.isYouTubeLink else { return false }

        let label = asset.listLabel
        if label == "YouTube" { return true }

        guard label.hasPrefix("YouTube ") else { return false }
        let suffix = String(label.dropFirst("YouTube ".count))
        return YouTubeLinkParser.videoID(from: suffix) != nil
    }

    private func applyYouTubeTitle(_ title: String, to asset: MediaAsset) {
        guard let index = videoAssets.firstIndex(where: { $0.id == asset.id }) else { return }

        do {
            let updated = try mediaRepository.updateDisplayName(for: videoAssets[index], to: title)
            videoAssets[index] = updated
        } catch {
            return
        }
    }

    private func preloadVideoDurations() async {
        for asset in videoAssets {
            await ensureVideoDuration(for: asset)
        }
    }

    func toggleExternalDisplay() {
        let newValue = !externalDisplayManager.isPresentationEnabled
        externalDisplayManager.setPresentationEnabled(newValue, viewModel: self)
    }

    func refreshExternalPresentation() {
        externalDisplayManager.refreshPresentation()
    }

    func presentAppTour() {
        isSettingsSheetPresented = false
        isAppTourPresented = true
    }

    func completeAppTour() {
        AppTourStore.markCompleted()
        isAppTourPresented = false
    }

    var isSimplePlayConnected: Bool {
        _ = simplePlayConnectionRefreshToken
        guard !settings.isSimplePlayManualMode else { return false }
        guard let lastActivity = simplePlaySync.lastClientActivityAt else { return false }
        return Date().timeIntervalSince(lastActivity) < 12
    }

    var simplePlaySyncDisplayState: SimplePlaySyncDisplayState {
        _ = simplePlayConnectionRefreshToken
        if settings.isSimplePlayManualMode {
            return .manual
        }
        if let lastActivity = simplePlaySync.lastClientActivityAt,
           Date().timeIntervalSince(lastActivity) < 12 {
            return .connected
        }
        return .disconnected
    }

    func setSimplePlayManualMode(_ enabled: Bool) {
        settings.isSimplePlayManualMode = enabled
        saveSettings()
        simplePlayConnectionRefreshToken &+= 1
    }

    func startSimplePlaySyncService() {
        simplePlaySync.start { [weak self] message in
            guard let self else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Lvoq Show is unavailable.")
            }
            return handleSimplePlaySyncMessage(message)
        }
        startSimplePlayConnectionMonitor()
    }

    private func startSimplePlayConnectionMonitor() {
        simplePlayConnectionMonitorTask?.cancel()
        simplePlayConnectionMonitorTask = Task { @MainActor in
            while !Task.isCancelled {
                simplePlayConnectionRefreshToken &+= 1
                try? await Task.sleep(for: .seconds(1))
            }
        }
    }

    private func handleSimplePlaySyncMessage(_ message: LyricPlaySyncMessage) -> LyricPlaySyncMessage {
        switch message.kind {
        case .catalogRequest:
            if let catalog = buildSimplePlayCatalog() {
                return LyricPlaySyncMessage(kind: .catalogResponse, catalog: catalog)
            }
            return LyricPlaySyncMessage(
                kind: .error,
                errorMessage: "Open a lyric in Lvoq Show to share its slides."
            )
        case .showSlide:
            guard let command = message.showSlide else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Missing show slide payload.")
            }
            if !settings.isSimplePlayManualMode {
                handleRemoteShowSlide(command)
            }
            return LyricPlaySyncMessage(kind: .linkSectionAck)
        case .linkSection:
            guard let command = message.linkSection else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Missing link section payload.")
            }
            applySimplePlaySectionLink(command)
            return LyricPlaySyncMessage(kind: .linkSectionAck)
        case .mediaCatalogRequest:
            return LyricPlaySyncMessage(kind: .mediaCatalogResponse, mediaCatalog: buildSimplePlayMediaCatalog())
        case .showMedia:
            guard let command = message.showMedia else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Missing show media payload.")
            }
            if !settings.isSimplePlayManualMode {
                guard handleRemoteShowMedia(command) else {
                    return LyricPlaySyncMessage(
                        kind: .error,
                        errorMessage: "Media asset is no longer available in Lvoq Show."
                    )
                }
            }
            return LyricPlaySyncMessage(kind: .linkSectionAck)
        case .presence:
            return LyricPlaySyncMessage(kind: .presenceAck)
        case .presentCue:
            guard let command = message.presentCue else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Missing present cue payload.")
            }
            guard applyDocPresentationCue(command) else {
                return LyricPlaySyncMessage(kind: .error, errorMessage: "Could not present the teaching cue.")
            }
            return LyricPlaySyncMessage(kind: .linkSectionAck)
        default:
            return LyricPlaySyncMessage(kind: .error, errorMessage: "Unsupported sync message.")
        }
    }

    func buildSimplePlayMediaCatalog() -> ShowMediaCatalog {
        let items = (imageAssets + videoAssets).map { asset in
            ShowMediaCatalogItem(
                assetID: asset.id,
                kind: asset.kind == .image ? .image : .video,
                displayName: asset.listLabel
            )
        }
        return ShowMediaCatalog(items: items)
    }

    func buildSimplePlayCatalog() -> LyricSlideCatalog? {
        guard let lyric = selectedLyric else { return nil }

        let slides = lyric.slides
            .sorted { $0.order < $1.order }
            .map { slide in
                let trimmedText = slide.text.trimmingCharacters(in: .whitespacesAndNewlines)
                let preview = trimmedText
                    .components(separatedBy: .newlines)
                    .first?
                    .trimmingCharacters(in: .whitespacesAndNewlines) ?? trimmedText

                return LyricSlideCatalogItem(
                    slideID: slide.id,
                    order: slide.order,
                    preview: preview,
                    text: trimmedText,
                    tag: slide.tag.rawValue,
                    linkedSectionID: slide.simplePlaySectionID
                )
            }

        return LyricSlideCatalog(
            lyricID: lyric.id,
            lyricTitle: lyric.title,
            slides: slides
        )
    }

    func handleRemoteShowSlide(_ command: ShowSlideCommand) {
        guard let lyric = lyrics.first(where: { $0.id == command.lyricID }) else { return }
        selectLyric(lyric)
        guard let slide = lyric.slides.first(where: { $0.id == command.slideID }) else { return }
        selectSlide(slide)
        refreshExternalPresentation()
    }

    @discardableResult
    func handleRemoteShowMedia(_ command: ShowMediaCommand) -> Bool {
        guard mediaAsset(withID: command.assetID) != nil else { return false }
        if command.hideLyrics {
            showLyrics = false
        }
        selectBackgroundMedia(withID: command.assetID)
        refreshExternalPresentation()
        return true
    }

    func applySimplePlaySectionLink(_ command: LinkSectionCommand) {
        guard var lyric = lyrics.first(where: { $0.id == command.lyricID }) else { return }
        guard let slideIndex = lyric.storedSlides.firstIndex(where: { $0.id == command.slideID }) else { return }

        lyric.storedSlides[slideIndex].simplePlaySectionID = command.sectionID
        if let projectID = command.projectID {
            lyric.simplePlayProjectID = projectID
            lyric.simplePlayProjectName = command.projectName
        }
        lyric.updatedAt = .now

        do {
            try lyricRepository.save(lyric)
        } catch {
            return
        }

        if let existingIndex = lyrics.firstIndex(where: { $0.id == lyric.id }) {
            lyrics[existingIndex] = lyric
        }
    }

    func imageURL(for asset: MediaAsset) -> URL {
        mediaRepository.fileURL(for: asset)
    }

    func videoURL(for asset: MediaAsset) -> URL {
        mediaRepository.fileURL(for: asset)
    }

    func isBackgroundSelected(_ asset: MediaAsset) -> Bool {
        selectedBackgroundAssetID == asset.id
    }

    func deleteMediaAsset(_ asset: MediaAsset) {
        do {
            try mediaRepository.delete(asset)
        } catch {
            return
        }

        switch asset.kind {
        case .image:
            imageAssets.removeAll { $0.id == asset.id }
            removeItemFromAllPlaylists(itemID: asset.id, kind: .image)
        case .video:
            videoAssets.removeAll { $0.id == asset.id }
            removeItemFromAllPlaylists(itemID: asset.id, kind: .video)
        }

        if selectedBackgroundAssetID == asset.id {
            selectedBackgroundAssetID = nil
            resetVideoPlaybackState()
        }

        if settings.defaultBackground.customImageAssetID == asset.id {
            settings.defaultBackground.useBundledPhoto()
            saveSettings()
        }

        videoDurationByFileName.removeValue(forKey: asset.fileName)
    }

    func renameMediaAsset(_ asset: MediaAsset, to newName: String) {
        let trimmed = newName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        do {
            let updatedAsset = try mediaRepository.updateDisplayName(for: asset, to: trimmed)
            switch updatedAsset.kind {
            case .image:
                guard let index = imageAssets.firstIndex(where: { $0.id == updatedAsset.id }) else { return }
                imageAssets[index] = updatedAsset
            case .video:
                guard let index = videoAssets.firstIndex(where: { $0.id == updatedAsset.id }) else { return }
                videoAssets[index] = updatedAsset
            }
        } catch {
            return
        }
    }

    func useBundledDefaultBackground() {
        settings.defaultBackground.useBundledPhoto()
        saveSettings()
    }

    func useLibraryImageAsDefaultBackground(_ asset: MediaAsset) {
        guard asset.kind == .image else { return }
        settings.defaultBackground.useLibraryImage(asset)
        saveSettings()
    }

    func importDefaultBackgroundImages(from urls: [URL]) async {
        let before = Set(imageAssets.map(\.id))
        await importImageFiles(from: urls)
        if let imported = imageAssets.first(where: { !before.contains($0.id) }) {
            useLibraryImageAsDefaultBackground(imported)
        }
    }

    func importDefaultBackgroundPhotos(_ items: [PhotosPickerItem]) async {
        let before = Set(imageAssets.map(\.id))
        selectedPhotoItems = items
        await importSelectedPhotos()
        if let imported = imageAssets.first(where: { !before.contains($0.id) }) {
            useLibraryImageAsDefaultBackground(imported)
        }
    }

    func importImageFiles(from urls: [URL]) async {
        mediaImportErrorMessage = nil
        var reservedNames = Set(imageAssets.map(\.listLabel))
        var failed = 0
        var lastError: String?

        for url in urls {
            let accessed = url.startAccessingSecurityScopedResource()
            defer {
                if accessed {
                    url.stopAccessingSecurityScopedResource()
                }
            }

            do {
                let proposed = (url.lastPathComponent as NSString).deletingPathExtension
                let displayName = MediaDisplayName.resolve(
                    proposed: proposed,
                    kind: .image,
                    existingNames: reservedNames
                )
                reservedNames.insert(displayName)

                let asset = try mediaRepository.importFile(
                    from: url,
                    kind: .image,
                    displayName: displayName
                )
                imageAssets.insert(asset, at: 0)
            } catch {
                failed += 1
                lastError = error.localizedDescription
            }
        }

        if failed > 0 {
            mediaImportErrorMessage = importFailureMessage(count: failed, lastError: lastError)
        }
    }

    func importVideoFiles(from urls: [URL]) async {
        mediaImportErrorMessage = nil
        var reservedNames = Set(videoAssets.map(\.listLabel))
        var failed = 0
        var lastError: String?

        for url in urls {
            let accessed = url.startAccessingSecurityScopedResource()
            defer {
                if accessed {
                    url.stopAccessingSecurityScopedResource()
                }
            }

            do {
                let proposed = (url.lastPathComponent as NSString).deletingPathExtension
                let displayName = MediaDisplayName.resolve(
                    proposed: proposed,
                    kind: .video,
                    existingNames: reservedNames
                )
                reservedNames.insert(displayName)

                let asset = try mediaRepository.importFile(
                    from: url,
                    kind: .video,
                    displayName: displayName
                )
                videoAssets.insert(asset, at: 0)
                await ensureVideoDuration(for: asset)
            } catch {
                failed += 1
                lastError = error.localizedDescription
            }
        }

        if failed > 0 {
            mediaImportErrorMessage = importFailureMessage(count: failed, lastError: lastError)
        }
    }

    private func importSelectedPhotos() async {
        mediaImportErrorMessage = nil
        var reservedNames = Set(imageAssets.map(\.listLabel))
        var failed = 0
        var lastError: String?

        for item in selectedPhotoItems {
            let photosLibraryName = PhotosPickerDisplayNameResolver.displayName(for: item)

            do {
                if let picked = try await item.loadTransferable(type: PickedImageFile.self) {
                    let accessed = picked.url.startAccessingSecurityScopedResource()
                    defer {
                        if accessed { picked.url.stopAccessingSecurityScopedResource() }
                    }

                    let displayName = MediaDisplayName.resolve(
                        proposed: photosLibraryName ?? picked.displayName,
                        kind: .image,
                        existingNames: reservedNames
                    )
                    reservedNames.insert(displayName)

                    let asset = try mediaRepository.importFile(
                        from: picked.url,
                        kind: .image,
                        displayName: displayName
                    )
                    imageAssets.insert(asset, at: 0)
                    continue
                }

                guard let data = try await item.loadTransferable(type: Data.self) else {
                    failed += 1
                    lastError = "The selected photo could not be read."
                    continue
                }

                let displayName = MediaDisplayName.resolve(
                    proposed: photosLibraryName,
                    kind: .image,
                    existingNames: reservedNames
                )
                reservedNames.insert(displayName)

                let asset = try mediaRepository.importData(
                    data,
                    kind: .image,
                    preferredExtension: "jpg",
                    displayName: displayName
                )
                imageAssets.insert(asset, at: 0)
            } catch {
                failed += 1
                lastError = error.localizedDescription
            }
        }

        selectedPhotoItems = []
        if failed > 0 {
            mediaImportErrorMessage = importFailureMessage(count: failed, lastError: lastError)
        }
    }

    private func importSelectedVideos() async {
        mediaImportErrorMessage = nil
        var reservedNames = Set(videoAssets.map(\.listLabel))
        var failed = 0
        var lastError: String?

        for item in selectedVideoItems {
            let photosLibraryName = PhotosPickerDisplayNameResolver.displayName(for: item)

            do {
                if let picked = try await item.loadTransferable(type: PickedVideoFile.self) {
                    let accessed = picked.url.startAccessingSecurityScopedResource()
                    defer {
                        if accessed { picked.url.stopAccessingSecurityScopedResource() }
                    }

                    let displayName = MediaDisplayName.resolve(
                        proposed: photosLibraryName ?? picked.displayName,
                        kind: .video,
                        existingNames: reservedNames
                    )
                    reservedNames.insert(displayName)

                    let asset = try mediaRepository.importFile(
                        from: picked.url,
                        kind: .video,
                        displayName: displayName
                    )
                    videoAssets.insert(asset, at: 0)
                    await ensureVideoDuration(for: asset)
                    continue
                }

                guard let data = try await item.loadTransferable(type: Data.self) else {
                    failed += 1
                    lastError = "The selected video could not be read."
                    continue
                }

                let displayName = MediaDisplayName.resolve(
                    proposed: photosLibraryName,
                    kind: .video,
                    existingNames: reservedNames
                )
                reservedNames.insert(displayName)

                let asset = try mediaRepository.importData(
                    data,
                    kind: .video,
                    preferredExtension: "mp4",
                    displayName: displayName
                )
                videoAssets.insert(asset, at: 0)
                await ensureVideoDuration(for: asset)
            } catch {
                failed += 1
                lastError = error.localizedDescription
            }
        }

        selectedVideoItems = []
        if failed > 0 {
            mediaImportErrorMessage = importFailureMessage(count: failed, lastError: lastError)
        }
    }

    private func importFailureMessage(count: Int, lastError: String?) -> String {
        let detail = lastError?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "Unknown error"
        if count == 1 {
            return "Could not import the file: \(detail)"
        }
        return "Could not import \(count) files. Last error: \(detail)"
    }

    private func seedSampleLyricsIfNeeded() {
        let samples = [
            LyricDocument(
                title: "Amazing Grace",
                content: "",
                storedSlides: LyricImportParser.parse(
                    """
                    Verse 1
                    Amazing grace, how sweet the sound
                    That saved a wretch like me
                    I once was lost, but now am found
                    Was blind, but now I see

                    Verse 2
                    Through many dangers, toils and snares
                    I have already come
                    'Tis grace hath brought me safe thus far
                    And grace will lead me home
                    """
                ).slides,
                language: .english
            ),
            LyricDocument(
                title: "How Great Thou Art",
                content: "",
                storedSlides: LyricImportParser.parse(
                    """
                    Verse
                    O Lord my God, when I in awesome wonder
                    Consider all the worlds Thy hands have made
                    I see the stars, I hear the rolling thunder
                    Thy power throughout the universe displayed

                    Chorus
                    Then sings my soul, my Savior God, to Thee
                    How great Thou art, how great Thou art
                    Then sings my soul, my Savior God, to Thee
                    How great Thou art, how great Thou art
                    """
                ).slides,
                language: .english
            )
        ]

        for var sample in samples {
            sample.syncContentFromSlides()
            try? lyricRepository.save(sample)
        }

        lyrics = samples
        if let first = samples.first {
            selectLyric(first)
        }
    }
}

private enum VideoControlsReveal {
    static let delayMilliseconds = 450
}

private struct PickedImageFile: Transferable {
    let url: URL
    let displayName: String

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(contentType: .image) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedImageFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
    }
}

// MARK: - Bible Presentation

extension AppViewModel {
    var selectedBibleVersion: BibleVersionManifest? {
        guard let selectedBibleVersionID else { return bibleVersions.first }
        return bibleVersions.first { $0.id == selectedBibleVersionID } ?? bibleVersions.first
    }

    var isBiblePresentationActive: Bool {
        bibleReadingSession != nil
    }

    var bibleSlides: [BiblePresentationSlide] {
        bibleReadingSession?.slides ?? []
    }

    var selectedBibleSlideIndex: Int? {
        bibleReadingSession?.previewSlideIndex
    }

    var recentBibleThemes: [LyricTheme] {
        Array(themes.prefix(8))
    }

    func loadBibleVersions() {
        do {
            try bibleVersionRepository.installBundledEditionsIfNeeded()
            bibleVersions = try bibleVersionRepository.loadManifests()
            if let savedID = settings.biblePresentation.selectedVersionID,
               bibleVersions.contains(where: { $0.id == savedID }) {
                selectedBibleVersionID = savedID
            } else if let match = bibleVersions.first(where: { $0.languageCode == BundledBibleCatalog.preferredLanguageCode }) {
                selectedBibleVersionID = match.id
                settings.biblePresentation.selectedVersionID = match.id
                saveSettings()
            } else {
                selectedBibleVersionID = bibleVersions.first?.id
            }

            if selectedBibleVersion != nil {
                Task { await reloadBibleIndex() }
            }
        } catch {
            bibleVersions = []
            selectedBibleVersionID = nil
            loadedBibleIndex = nil
            loadedBibleSearchIndex = nil
        }
    }

    func openBiblePresentation() {
        isBiblePresentationPresented = true
        bibleImportErrorMessage = nil
        if loadedBibleIndex == nil, selectedBibleVersion != nil {
            Task { await reloadBibleIndex() }
        }
    }

    func updateBibleSearchQuery(_ query: String) {
        bibleSearchQuery = query
        bibleSearchTask?.cancel()

        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let index = loadedBibleIndex else {
            bibleSearchHints = []
            isSearchingBible = false
            return
        }

        guard !trimmed.isEmpty else {
            bibleSearchHints = []
            isSearchingBible = false
            return
        }

        if let referenceHints = BibleSearchEngine.referenceHints(for: trimmed, in: index, limit: 12),
           !referenceHints.isEmpty {
            bibleSearchHints = referenceHints
            isSearchingBible = false
            return
        }

        guard trimmed.count >= 3 else {
            bibleSearchHints = []
            isSearchingBible = false
            return
        }

        guard let searchIndex = loadedBibleSearchIndex else {
            bibleSearchHints = []
            isSearchingBible = true
            return
        }

        isSearchingBible = true
        let snapshot = trimmed
        bibleSearchTask = Task {
            try? await Task.sleep(nanoseconds: 280_000_000)
            guard !Task.isCancelled else { return }

            let hints = BibleSearchEngine.hints(
                for: snapshot,
                in: index,
                searchIndex: searchIndex,
                limit: 12
            )

            await MainActor.run {
                guard bibleSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines) == snapshot else { return }
                bibleSearchHints = hints
                isSearchingBible = false
            }
        }
    }

    func importBibleVersion(from url: URL) {
        bibleImportErrorMessage = nil
        do {
            let (manifest, index) = try bibleVersionRepository.importXML(
                from: url,
                suggestedName: url.deletingPathExtension().lastPathComponent
            )
            var manifests = bibleVersions
            manifests.insert(manifest, at: 0)
            try bibleVersionRepository.saveManifests(manifests)
            bibleVersions = manifests
            selectedBibleVersionID = manifest.id
            loadedBibleIndex = index
            rebuildBibleSearchIndex(from: index)
            settings.biblePresentation.selectedVersionID = manifest.id
            saveSettings()
        } catch {
            bibleImportErrorMessage = error.localizedDescription
        }
    }

    func deleteBibleVersion(_ manifest: BibleVersionManifest) {
        do {
            try bibleVersionRepository.delete(manifest)
            var manifests = bibleVersions
            manifests.removeAll { $0.id == manifest.id }
            try bibleVersionRepository.saveManifests(manifests)
            bibleVersions = manifests

            if bibleReadingSession?.versionID == manifest.id {
                clearBibleReadingSession()
            }

            if selectedBibleVersionID == manifest.id {
                selectedBibleVersionID = manifests.first?.id
                settings.biblePresentation.selectedVersionID = selectedBibleVersionID
                saveSettings()
                loadedBibleIndex = nil
                loadedBibleSearchIndex = nil
                if selectedBibleVersion != nil {
                    Task { await reloadBibleIndex() }
                }
            }
        } catch {
            bibleImportErrorMessage = error.localizedDescription
        }
    }

    func selectBibleVersion(_ manifest: BibleVersionManifest) {
        selectedBibleVersionID = manifest.id
        settings.biblePresentation.selectedVersionID = manifest.id
        saveSettings()
        loadedBibleIndex = nil
        loadedBibleSearchIndex = nil
        bibleSearchHints = []
        Task { await reloadBibleIndex() }
    }

    @discardableResult
    func presentBibleHint(_ hint: BibleSearchHint) -> Bool {
        guard let index = loadedBibleIndex,
              let version = selectedBibleVersion else { return false }

        let (bookNumber, chapter, _) = passageContext(for: hint)
        let slides = BibleSlideBuilder.slides(
            for: hint,
            index: index,
            style: settings.biblePresentation.style,
            containerSize: presentationLayoutCanvasSize
        )
        guard !slides.isEmpty else { return false }

        bibleReadingSession = BibleReadingSession(
            versionID: version.id,
            versionName: version.prettyDisplayName,
            bookNumber: bookNumber,
            chapter: chapter,
            slides: slides,
            previewSlideIndex: 0,
            stripFocusIndex: 0
        )
        showLyrics = true
        slidePresentationToken += 1
        isBiblePresentationPresented = false
        return true
    }

    @discardableResult
    func presentBibleSelection(bookNumber: Int, chapter: Int, verse: Int?) -> Bool {
        guard let index = loadedBibleIndex,
              let version = selectedBibleVersion else { return false }

        let slides = BibleSlideBuilder.initialSlides(
            bookNumber: bookNumber,
            chapter: chapter,
            verse: verse,
            index: index,
            style: settings.biblePresentation.style,
            containerSize: presentationLayoutCanvasSize
        )
        guard !slides.isEmpty else { return false }

        bibleReadingSession = BibleReadingSession(
            versionID: version.id,
            versionName: version.prettyDisplayName,
            bookNumber: bookNumber,
            chapter: chapter,
            slides: slides,
            previewSlideIndex: 0,
            stripFocusIndex: 0
        )
        showLyrics = true
        slidePresentationToken += 1
        isBiblePresentationPresented = false
        return true
    }

    func selectBibleSlide(at index: Int) {
        guard var session = bibleReadingSession else { return }
        session.presentSlide(at: index)
        bibleReadingSession = session
        slidePresentationToken += 1
        showLyrics = true
    }

    func goToPreviousBibleSlide() {
        guard var session = bibleReadingSession, session.canGoPreviousInStrip else { return }
        session.focusStrip(at: session.stripFocusIndex - 1)
        bibleReadingSession = session
    }

    func goToNextBibleSlide() {
        guard var session = bibleReadingSession else { return }

        if session.stripFocusIndex + 1 < session.slides.count {
            session.focusStrip(at: session.stripFocusIndex + 1)
            bibleReadingSession = session
            return
        }

        guard let index = loadedBibleIndex,
              let nextSlide = BibleSlideBuilder.nextAppendableSlide(
                after: session,
                bibleIndex: index,
                style: settings.biblePresentation.style,
                containerSize: presentationLayoutCanvasSize
              ) else { return }

        session.slides.append(nextSlide)
        session.focusStrip(at: session.slides.count - 1)
        bibleReadingSession = session
    }

    func bibleCanGoNext(in session: BibleReadingSession) -> Bool {
        guard let index = loadedBibleIndex else { return false }
        return session.canGoNextInStrip(
            in: index,
            style: settings.biblePresentation.style,
            containerSize: presentationLayoutCanvasSize
        )
    }

    func applyBibleTheme(_ theme: LyricTheme) {
        settings.biblePresentation.style = theme.style
        settings.biblePresentation.selectedThemeID = theme.id
        saveSettings()
        refreshBibleSlidesIfNeeded()
    }

    func updateBibleTransitionProfile(_ update: (inout SlideAnimationProfile) -> Void) {
        update(&settings.biblePresentation.animationProfile)
        settings.biblePresentation.animationProfile.resetEffects()
        saveSettings()
    }

    func clearBibleReadingSession() {
        bibleReadingSession = nil
        docPresentationCue = nil
    }

    @discardableResult
    func applyDocPresentationCue(_ command: PresentCueCommand) -> Bool {
        let directory = FileManager.default.temporaryDirectory
        var background: PresentationBackground?
        if let videoBase64 = command.videoBase64,
           let data = Data(base64Encoded: videoBase64),
           !data.isEmpty {
            let ext = Self.safeMediaExtension(command.mediaExtension) ?? "mp4"
            let url = directory.appendingPathComponent("lvoqdoc-cue.\(ext)")
            do {
                try data.write(to: url, options: .atomic)
                background = PresentationBackground(url: url, kind: .video, youtubeVideoID: nil)
            } catch {
                return false
            }
        } else if let imageBase64 = command.imageJPEGBase64,
                  let data = Data(base64Encoded: imageBase64),
                  !data.isEmpty {
            let url = directory.appendingPathComponent("lvoqdoc-cue.jpg")
            do {
                try data.write(to: url, options: .atomic)
                background = PresentationBackground(url: url, kind: .image, youtubeVideoID: nil)
            } catch {
                return false
            }
        }

        bibleReadingSession = nil
        selectedSlideIndex = nil
        docPresentationCue = DocPresentationCue(
            title: command.title,
            body: command.body,
            reference: command.reference,
            background: background
        )
        slidePresentationToken += 1
        let hasText = !command.body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        showLyrics = hasText
        showBackground = true
        return true
    }

    private static func safeMediaExtension(_ raw: String?) -> String? {
        guard let raw else { return nil }
        let cleaned = raw.lowercased().filter { $0.isLetter || $0.isNumber }
        guard !cleaned.isEmpty, cleaned.count <= 5 else { return nil }
        return cleaned
    }

    func dismissBibleReadingSession() {
        clearBibleReadingSession()
        showLyrics = false
    }

    func refreshBibleSlidesIfNeeded() {
        guard var session = bibleReadingSession,
              let index = loadedBibleIndex else { return }

        let slides = BibleSlideBuilder.rebuildSlides(
            from: session,
            index: index,
            style: settings.biblePresentation.style,
            containerSize: presentationLayoutCanvasSize
        )
        guard !slides.isEmpty else { return }

        let preservedPreview = min(session.previewSlideIndex, slides.count - 1)
        let preservedFocus = min(session.stripFocusIndex, slides.count - 1)
        session.slides = slides
        session.previewSlideIndex = preservedPreview
        session.stripFocusIndex = preservedFocus
        bibleReadingSession = session
        slidePresentationToken += 1
    }

    private func passageContext(for hint: BibleSearchHint) -> (Int, Int, Int?) {
        switch hint.kind {
        case let .reference(bookNumber, chapter, verse):
            return (bookNumber, chapter, verse)
        case let .textMatch(location, _):
            return (location.bookNumber, location.chapter, location.verse)
        }
    }

    @MainActor
    func reloadBibleIndex() async {
        guard let version = selectedBibleVersion else {
            loadedBibleIndex = nil
            loadedBibleSearchIndex = nil
            bibleSearchHints = []
            return
        }

        isLoadingBibleIndex = true
        let requestID = version.id
        defer {
            if selectedBibleVersionID == requestID {
                isLoadingBibleIndex = false
            }
        }

        do {
            let xmlURL = bibleVersionRepository.xmlURL(for: version)
            let indexURL = xmlURL
                .deletingLastPathComponent()
                .appendingPathComponent("\(version.id.uuidString).index.json")
            let index = try await Task.detached(priority: .userInitiated) {
                try BibleVersionRepository.loadCachedOrParse(xmlURL: xmlURL, indexURL: indexURL)
            }.value
            guard selectedBibleVersionID == requestID else { return }
            loadedBibleIndex = index
            if !bibleSearchQuery.isEmpty {
                updateBibleSearchQuery(bibleSearchQuery)
            }
            rebuildBibleSearchIndex(from: index)
        } catch {
            loadedBibleIndex = nil
            loadedBibleSearchIndex = nil
            bibleSearchHints = []
            bibleImportErrorMessage = error.localizedDescription
        }
    }

    private func rebuildBibleSearchIndex(from index: BibleVersionIndex) {
        bibleSearchTask?.cancel()
        isSearchingBible = false
        loadedBibleSearchIndex = nil

        Task.detached(priority: .userInitiated) {
            let built = BibleSearchIndex.build(from: index)
            await MainActor.run { [self] in
                loadedBibleSearchIndex = built
                if !bibleSearchQuery.isEmpty {
                    updateBibleSearchQuery(bibleSearchQuery)
                }
            }
        }
    }
}


private struct PickedVideoFile: Transferable {
    let url: URL
    let displayName: String

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(contentType: .movie) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedVideoFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
        FileRepresentation(contentType: .mpeg4Movie) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedVideoFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
        FileRepresentation(contentType: .quickTimeMovie) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedVideoFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
        FileRepresentation(contentType: .video) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedVideoFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
        FileRepresentation(contentType: .audiovisualContent) { file in
            SentTransferredFile(file.url)
        } importing: { received in
            PickedVideoFile(
                url: received.file,
                displayName: (received.file.lastPathComponent as NSString).deletingPathExtension
            )
        }
    }
}
