//
//  ProPresenterPlaylistImporter.swift
//  Lyriora
//

import Foundation

struct ProPresenterImportOptions: Sendable {
    var includeMedia: Bool
    var importAllArchiveMedia: Bool

    static let `default` = ProPresenterImportOptions(
        includeMedia: true,
        importAllArchiveMedia: false
    )
}

struct ProPresenterImportProgress: Sendable {
    enum Phase: String, Sendable {
        case lyrics
        case media
    }

    var phase: Phase
    var completed: Int
    var total: Int
    var currentName: String
}

struct ProPresenterPlaylistImportResult: Sendable {
    let playlistName: String
    let playlist: LibraryPlaylist
    let createdLyrics: [LyricDocument]
    let importedMedia: [MediaAsset]
    let matchedExistingCount: Int
    let matchedExistingMediaCount: Int
    let skippedItems: [String]
    let updatedLyrics: [LyricDocument]
}

private struct PendingLyricMediaLinks: Sendable {
    let lyricID: UUID
    let defaultBackgroundFileName: String?
    let slideBackgroundFileNames: [String?]
    let referencedFileNames: Set<String>
}

enum ProPresenterPlaylistImporter {
    private static let presentationPathPattern = #"Libraries/Presentations/(.+?\.pro)"#
    private static let inMemoryProThreshold: UInt64 = 4 * 1024 * 1024
    private static let maxImportedMediaBytes: UInt64 = 250 * 1024 * 1024

    static func `import`(
        archiveURL: URL,
        existingLyrics: [LyricDocument],
        existingMedia: [MediaAsset],
        mediaRepository: MediaRepositoryProtocol,
        options: ProPresenterImportOptions = .default,
        progress: ((ProPresenterImportProgress) -> Void)? = nil
    ) throws -> ProPresenterPlaylistImportResult {
        let entries = try ProPresenterZipReader.listStoredEntries(from: archiveURL)
        let entryMap = ProPresenterZipReader.entryMap(from: entries)

        guard let indexEntry = ProPresenterZipReader.playlistIndexEntry(in: entries) else {
            throw ImportError.missingIndex
        }
        let indexData = try ProPresenterZipReader.loadSmallEntryData(indexEntry, from: archiveURL)

        let orderedFiles = uniqueOrderedPresentationFiles(from: indexData)
        let playlistName = playlistTitle(from: indexData) ?? (archiveURL.deletingPathExtension().lastPathComponent)
        let archiveMediaEntryNames = entries
            .filter { ProPresenterZipReader.isMediaEntryName($0.entryName) }
            .map(\.entryName)

        var itemIDs: [UUID] = []
        var createdLyrics: [LyricDocument] = []
        var matched = 0
        var skipped: [String] = []
        var referencedMedia = Set<String>()
        var pendingMediaLinks: [PendingLyricMediaLinks] = []
        var refreshedLyrics: [LyricDocument] = []

        for (index, fileName) in orderedFiles.enumerated() {
            progress?(
                ProPresenterImportProgress(
                    phase: .lyrics,
                    completed: index,
                    total: orderedFiles.count,
                    currentName: fileName
                )
            )

            guard let entry = ProPresenterZipReader.presentationEntry(named: fileName, in: entries) else {
                skipped.append(fileName)
                continue
            }

            let title = ProPresenterPresentationParser.presentationTitle(fromArchiveName: fileName)
            let loaded = try loadParsedPresentation(
                entry: entry,
                from: archiveURL,
                fileName: fileName,
                archiveMediaEntryNames: archiveMediaEntryNames,
                referencedMedia: &referencedMedia
            )
            let parsedPresentation = loaded.presentation
            let richSlides = parsedPresentation.lyricSlides

            if let existing = matchLyric(title: title, fileName: fileName, in: existingLyrics + createdLyrics) {
                itemIDs.append(existing.id)
                matched += 1
                if !richSlides.isEmpty {
                    let refreshed = lyricDocument(
                        byRefreshing: existing,
                        richSlides: richSlides,
                        title: title,
                        fileName: fileName
                    )
                    if refreshed != existing {
                        refreshedLyrics.append(refreshed)
                    }
                }
                if options.includeMedia {
                    enqueueMediaLinks(
                        for: existing.id,
                        parsedPresentation: parsedPresentation,
                        referencedInPresentation: loaded.referencedFileNames,
                        pending: &pendingMediaLinks
                    )
                }
                continue
            }

            guard parsedPresentation.hasImportableContent else {
                skipped.append(title)
                continue
            }

            let body = richSlides.map(\.text).joined(separator: "\n\n")
            let parsed = LyricImportParser.parse(body)
            let lyricTitle = parsed.title ?? title

            let slides: [LyricSlide] = richSlides.enumerated().map { index, rich in
                LyricSlide(
                    order: index,
                    text: rich.text,
                    tag: .unknown,
                    style: rich.style,
                    wordFontSizeOverrides: rich.wordFontSizeOverrides,
                    proPresenterLabel: rich.proPresenterLabel
                )
            }

            var lyric = LyricDocument(
                title: lyricTitle,
                content: body,
                storedSlides: slides,
                sourceSections: parsed.sections,
                styleProfile: lyricStyleProfile(from: richSlides),
                language: parsed.language,
                defaultBackgroundMediaAssetID: nil
            )
            enqueueMediaLinks(
                for: lyric.id,
                parsedPresentation: parsedPresentation,
                referencedInPresentation: loaded.referencedFileNames,
                pending: &pendingMediaLinks
            )
            lyric.syncContentFromSlides()
            createdLyrics.append(lyric)
            itemIDs.append(lyric.id)
        }

        guard !itemIDs.isEmpty else {
            throw ImportError.emptyPlaylist
        }

        var importedMedia: [MediaAsset] = []
        var matchedMedia = 0

        if options.includeMedia {
            let mediaEntries = mediaEntriesToImport(
                allEntries: entries,
                referencedNames: referencedMedia,
                importAllArchiveMedia: options.importAllArchiveMedia
            )

            let tempRoot = FileManager.default.temporaryDirectory
                .appendingPathComponent("lvoqshow-prop-import-\(UUID().uuidString)", isDirectory: true)
            try FileManager.default.createDirectory(at: tempRoot, withIntermediateDirectories: true)
            defer { try? FileManager.default.removeItem(at: tempRoot) }

            for (index, entry) in mediaEntries.enumerated() {
                progress?(
                    ProPresenterImportProgress(
                        phase: .media,
                        completed: index,
                        total: mediaEntries.count,
                        currentName: entry.entryName
                    )
                )

                let displayName = (entry.entryName as NSString).deletingPathExtension
                if matchMedia(displayName: displayName, in: existingMedia + importedMedia) != nil {
                    matchedMedia += 1
                    continue
                }

                guard let kind = ProPresenterZipReader.mediaKind(for: entry.entryName) else { continue }
                let mediaSize = entry.uncompressedSize > 0 ? entry.uncompressedSize : entry.compressedSize
                if mediaSize > maxImportedMediaBytes {
                    skipped.append(entry.entryName)
                    continue
                }

                let tempURL = tempRoot.appendingPathComponent(entry.entryName)
                try ProPresenterZipReader.extractStoredEntry(entry, from: archiveURL, to: tempURL)
                let asset = try mediaRepository.importFile(
                    from: tempURL,
                    kind: kind,
                    displayName: displayName
                )
                importedMedia.append(asset)
            }
        }

        var updatedLyrics: [LyricDocument] = []
        if options.includeMedia, !pendingMediaLinks.isEmpty {
            let catalog = existingMedia + importedMedia
            let fileMap = ProPresenterMediaLinking.fileNameMap(from: catalog)
            applyMediaLinks(
                pendingMediaLinks,
                created: &createdLyrics,
                existing: existingLyrics,
                fileMap: fileMap,
                catalog: catalog,
                updatedExisting: &updatedLyrics
            )
        }

        for lyric in refreshedLyrics {
            if let index = updatedLyrics.firstIndex(where: { $0.id == lyric.id }) {
                updatedLyrics[index] = lyric
            } else if let index = createdLyrics.firstIndex(where: { $0.id == lyric.id }) {
                createdLyrics[index] = lyric
            } else {
                updatedLyrics.append(lyric)
            }
        }

        let playlist = LibraryPlaylist(name: playlistName, kind: .lyric, itemIDs: itemIDs)
        return ProPresenterPlaylistImportResult(
            playlistName: playlistName,
            playlist: playlist,
            createdLyrics: createdLyrics,
            importedMedia: importedMedia,
            matchedExistingCount: matched,
            matchedExistingMediaCount: matchedMedia,
            skippedItems: skipped,
            updatedLyrics: updatedLyrics
        )
    }

    private struct LoadedPresentation: Sendable {
        let presentation: ProPresenterParsedPresentation
        let referencedFileNames: Set<String>
    }

    private static func loadParsedPresentation(
        entry: ProPresenterZipEntry,
        from archiveURL: URL,
        fileName: String,
        archiveMediaEntryNames: [String],
        referencedMedia: inout Set<String>
    ) throws -> LoadedPresentation {
        let parsedPresentation: ProPresenterParsedPresentation
        var localReferenced = Set<String>()

        if entry.compressedSize <= inMemoryProThreshold {
            let presentationData = try ProPresenterZipReader.loadSmallEntryData(entry, from: archiveURL)
            localReferenced = ProPresenterPresentationParser.referencedMediaFileNames(
                inPresentationData: presentationData,
                archiveMediaEntryNames: archiveMediaEntryNames
            )
            parsedPresentation = ProPresenterPresentationParser.parsePresentation(fromPresentationData: presentationData)
        } else {
            let tempURL = try materialize(entry: entry, from: archiveURL, suggestedName: fileName)
            defer { try? FileManager.default.removeItem(at: tempURL) }
            localReferenced = ProPresenterPresentationParser.referencedMediaFileNames(
                at: tempURL,
                archiveMediaEntryNames: archiveMediaEntryNames
            )
            parsedPresentation = ProPresenterPresentationParser.parsePresentation(fromPresentationAt: tempURL)
        }

        let richSlides = parsedPresentation.lyricSlides
        for mediaName in richSlides.compactMap(\.proPresenterBackgroundMediaFileName) {
            localReferenced.insert(mediaName)
        }
        for mediaName in ProPresenterPresentationParser.mediaFileNames(from: parsedPresentation.presentationCues) {
            localReferenced.insert(mediaName)
        }
        if let defaultBackground = parsedPresentation.defaultBackgroundMediaFileName {
            localReferenced.insert(defaultBackground)
        }

        let sanitized = Set(
            ProPresenterPresentationParser.sanitizeReferencedMediaNames(
                Array(localReferenced),
                archiveMediaEntryNames: archiveMediaEntryNames
            )
        )
        localReferenced = sanitized
        referencedMedia.formUnion(localReferenced)

        return LoadedPresentation(
            presentation: parsedPresentation,
            referencedFileNames: localReferenced
        )
    }

    private static func enqueueMediaLinks(
        for lyricID: UUID,
        parsedPresentation: ProPresenterParsedPresentation,
        referencedInPresentation: Set<String>,
        pending: inout [PendingLyricMediaLinks]
    ) {
        let richSlides = parsedPresentation.lyricSlides

        pending.append(
            PendingLyricMediaLinks(
                lyricID: lyricID,
                defaultBackgroundFileName: parsedPresentation.defaultBackgroundMediaFileName,
                slideBackgroundFileNames: richSlides.map(\.proPresenterBackgroundMediaFileName),
                referencedFileNames: referencedInPresentation
            )
        )
    }

    private static func lyricStyleProfile(from slides: [RichTextSlide]) -> LyricStyleProfile {
        guard let first = slides.first?.style else { return .default }
        var profile = LyricStyleProfile.default
        profile.defaultStyle = first
        return profile
    }

    private static func materialize(entry: ProPresenterZipEntry, from archiveURL: URL, suggestedName: String) throws -> URL {
        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(suggestedName)
        if FileManager.default.fileExists(atPath: tempURL.path) {
            try FileManager.default.removeItem(at: tempURL)
        }
        try ProPresenterZipReader.extractStoredEntry(entry, from: archiveURL, to: tempURL)
        return tempURL
    }

    private static func mediaEntriesToImport(
        allEntries: [ProPresenterZipEntry],
        referencedNames: Set<String>,
        importAllArchiveMedia: Bool
    ) -> [ProPresenterZipEntry] {
        let mediaEntries = allEntries.filter { ProPresenterZipReader.isMediaEntryName($0.entryName) }
        if importAllArchiveMedia {
            return mediaEntries
        }
        return mediaEntries.filter { entry in
            mediaEntryMatchesReferenced(entry.entryName, referencedNames: referencedNames)
        }
    }

    private static func mediaEntryMatchesReferenced(_ entryName: String, referencedNames: Set<String>) -> Bool {
        let entryLower = entryName.lowercased()
        let entryStem = LibrarySearch.normalize((entryName as NSString).deletingPathExtension)
        let entryBase = (entryName as NSString).lastPathComponent.lowercased()

        for raw in referencedNames {
            let normalized = ProPresenterPresentationParser.normalizeMediaAssetFileName(raw) ?? raw
            let baseName = (normalized as NSString).lastPathComponent
            let candidates = [
                normalized.lowercased(),
                baseName.lowercased(),
                raw.lowercased(),
                LibrarySearch.normalize(normalized),
                LibrarySearch.normalize(baseName),
                LibrarySearch.normalize(raw),
            ]

            for candidate in candidates where !candidate.isEmpty {
                if entryLower == candidate { return true }
                if entryStem == candidate { return true }
                if LibrarySearch.normalize(entryName) == candidate { return true }
                if ProPresenterMediaLinking.mediaStemMatchesReference(candidate, catalogStem: entryStem) { return true }
                if entryBase.contains(baseName.lowercased()) || baseName.lowercased().contains(entryBase) { return true }
            }
        }
        return false
    }

    private static func matchMedia(displayName: String, in media: [MediaAsset]) -> MediaAsset? {
        let target = LibrarySearch.normalize(displayName)
        return media.first {
            LibrarySearch.normalize($0.listLabel) == target
                || LibrarySearch.normalize($0.fileName) == target
        }
    }

    private static func playlistTitle(from data: Data) -> String? {
        let latin1 = String(data: data, encoding: .isoLatin1) ?? ""
        let pattern = #"([A-Za-zÁÉÍÓÚÑáéíóúñ0-9][A-Za-z0-9ÁÉÍÓÚÑáéíóúñ \-]{4,80})j"#
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return nil }
        let range = NSRange(latin1.startIndex..<latin1.endIndex, in: latin1)
        guard let match = regex.firstMatch(in: latin1, range: range),
              match.numberOfRanges > 1,
              let titleRange = Range(match.range(at: 1), in: latin1) else {
            return nil
        }
        return String(latin1[titleRange]).trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private static func uniqueOrderedPresentationFiles(from data: Data) -> [String] {
        let latin1 = String(data: data, encoding: .isoLatin1) ?? ""
        guard let regex = try? NSRegularExpression(pattern: presentationPathPattern) else { return [] }

        let nsRange = NSRange(latin1.startIndex..<latin1.endIndex, in: latin1)
        let matches = regex.matches(in: latin1, range: nsRange)

        var seen = Set<String>()
        var ordered: [String] = []

        for match in matches {
            guard match.numberOfRanges > 1,
                  let fileRange = Range(match.range(at: 1), in: latin1) else { continue }
            let fileName = normalizePresentationFileName(String(latin1[fileRange]))
            guard fileName.hasSuffix(".pro") else { continue }
            if seen.insert(fileName).inserted {
                ordered.append(fileName)
            }
        }

        return ordered
    }

    private static func applyMediaLinks(
        _ links: [PendingLyricMediaLinks],
        created: inout [LyricDocument],
        existing: [LyricDocument],
        fileMap: [String: UUID],
        catalog: [MediaAsset],
        updatedExisting: inout [LyricDocument]
    ) {
        guard !fileMap.isEmpty else { return }

        for link in links {
            if let index = created.firstIndex(where: { $0.id == link.lyricID }) {
                ProPresenterMediaLinking.applyMediaLinks(
                    to: &created[index],
                    defaultBackgroundFileName: link.defaultBackgroundFileName,
                    slideBackgroundFileNames: link.slideBackgroundFileNames,
                    referencedFileNames: link.referencedFileNames,
                    fileMap: fileMap,
                    catalog: catalog
                )
            } else if var lyric = existing.first(where: { $0.id == link.lyricID }) {
                ProPresenterMediaLinking.applyMediaLinks(
                    to: &lyric,
                    defaultBackgroundFileName: link.defaultBackgroundFileName,
                    slideBackgroundFileNames: link.slideBackgroundFileNames,
                    referencedFileNames: link.referencedFileNames,
                    fileMap: fileMap,
                    catalog: catalog
                )
                updatedExisting.append(lyric)
            }
        }
    }

    private static func normalizePresentationFileName(_ raw: String) -> String {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        return ((trimmed as NSString).lastPathComponent as String)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private static func lyricDocument(
        byRefreshing existing: LyricDocument,
        richSlides: [RichTextSlide],
        title: String,
        fileName: String
    ) -> LyricDocument {
        var lyric = existing
        let previousByOrder = Dictionary(
            (lyric.storedSlides.isEmpty ? lyric.slides : lyric.storedSlides).map { ($0.order, $0) },
            uniquingKeysWith: { first, _ in first }
        )

        let slides: [LyricSlide] = richSlides.enumerated().map { index, rich in
            let previous = previousByOrder[index]
            return LyricSlide(
                id: previous?.id ?? UUID(),
                order: index,
                text: rich.text,
                tag: previous?.tag ?? .unknown,
                style: rich.style,
                wordFontSizeOverrides: rich.wordFontSizeOverrides,
                sourceSectionID: previous?.sourceSectionID,
                simplePlaySectionID: previous?.simplePlaySectionID,
                backgroundMediaAssetID: previous?.backgroundMediaAssetID,
                importedBackgroundMediaAssetID: previous?.importedBackgroundMediaAssetID,
                proPresenterLabel: rich.proPresenterLabel
            )
        }

        lyric.storedSlides = slides
        lyric.syncContentFromSlides()
        if lyric.title.isEmpty || LibrarySearch.normalize(lyric.title) == LibrarySearch.normalize(fileName) {
            lyric.title = title
        }
        return lyric
    }

    private static func matchLyric(
        title: String,
        fileName: String,
        in lyrics: [LyricDocument]
    ) -> LyricDocument? {
        let candidates = [
            LibrarySearch.normalize(title),
            LibrarySearch.normalize(fileName.replacingOccurrences(of: ".pro", with: "").replacingOccurrences(of: "_", with: " ")),
            LibrarySearch.normalize(fileName.replacingOccurrences(of: ".pro", with: "")),
        ].filter { !$0.isEmpty }

        for lyric in lyrics {
            let lyricTitle = LibrarySearch.normalize(lyric.title)
            if candidates.contains(lyricTitle) {
                return lyric
            }
            if candidates.contains(where: { lyricTitle.contains($0) || $0.contains(lyricTitle) }) {
                return lyric
            }
        }
        return nil
    }

    enum ImportError: LocalizedError {
        case missingIndex
        case emptyPlaylist

        var errorDescription: String? {
            switch self {
            case .missingIndex:
                "The ProPresenter playlist archive is missing its index file (\"data\"). The archive may use an unsupported ZIP format."
            case .emptyPlaylist:
                "No lyrics could be resolved from this ProPresenter playlist."
            }
        }
    }
}