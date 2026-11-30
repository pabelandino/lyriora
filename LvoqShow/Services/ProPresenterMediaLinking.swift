//
//  ProPresenterMediaLinking.swift
//  LvoqShow
//

import Foundation

enum ProPresenterMediaLinking {
    /// ProPresenter often references `Name.mov` while the archive stores `Name-1.mov`.
    static func mediaStemMatchesReference(_ referenceStem: String, catalogStem: String) -> Bool {
        let ref = LibrarySearch.normalize(referenceStem)
        let cat = LibrarySearch.normalize(catalogStem)
        guard !ref.isEmpty, !cat.isEmpty else { return false }
        if ref == cat { return true }

        func base(_ stem: String) -> String {
            stem.replacingOccurrences(of: #"-?\d+$"#, with: "", options: .regularExpression)
        }
        let refBase = base(ref)
        let catBase = base(cat)
        if !refBase.isEmpty, refBase == catBase { return true }
        if refBase.count > 5, catBase.hasPrefix(refBase) { return true }
        if catBase.count > 5, refBase.hasPrefix(catBase) { return true }
        return false
    }

    static func labelsMatch(referencedName: String, asset: MediaAsset) -> Bool {
        let refStem = LibrarySearch.normalize(
            (ProPresenterPresentationParser.normalizeMediaAssetFileName(referencedName)
                ?? (referencedName as NSString).lastPathComponent) as String
        )
        let label = LibrarySearch.normalize(asset.listLabel)
        guard !refStem.isEmpty, !label.isEmpty else { return false }
        if refStem == label { return true }
        if mediaStemMatchesReference(refStem, catalogStem: label) { return true }
        if refStem.count > 4, label.contains(refStem) { return true }
        if label.count > 4, refStem.contains(label) { return true }
        return false
    }
    static func fileNameMap(from media: [MediaAsset]) -> [String: UUID] {
        var map: [String: UUID] = [:]

        func put(_ key: String, id: UUID) {
            let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !trimmed.isEmpty else { return }

            let lower = trimmed.lowercased()
            if map[lower] == nil {
                map[lower] = id
            }

            let normalized = LibrarySearch.normalize(trimmed)
            if !normalized.isEmpty, map[normalized] == nil {
                map[normalized] = id
            }
        }

        for asset in media {
            put(asset.fileName, id: asset.id)
            put(asset.listLabel, id: asset.id)

            let ext = (asset.fileName as NSString).pathExtension
            if !ext.isEmpty {
                put("\(asset.listLabel).\(ext)", id: asset.id)
            }
        }

        return map
    }

    static func resolveAssetID(for rawFileName: String, fileMap: [String: UUID]) -> UUID? {
        let normalized = ProPresenterPresentationParser.normalizeMediaAssetFileName(rawFileName) ?? rawFileName
        let stem = (normalized as NSString).deletingPathExtension

        let candidates = [
            normalized,
            normalized.lowercased(),
            LibrarySearch.normalize(normalized),
            stem,
            stem.lowercased(),
            LibrarySearch.normalize(stem),
        ]

        for candidate in candidates where !candidate.isEmpty {
            if let id = fileMap[candidate] { return id }
            if let id = fileMap[candidate.lowercased()] { return id }
            if let id = fileMap[LibrarySearch.normalize(candidate)] { return id }
        }
        return nil
    }

    static func resolveAssetID(for rawFileName: String, in media: [MediaAsset]) -> UUID? {
        let fileMap = fileNameMap(from: media)
        if let id = resolveAssetID(for: rawFileName, fileMap: fileMap) {
            return id
        }

        let stem = LibrarySearch.normalize(
            (ProPresenterPresentationParser.normalizeMediaAssetFileName(rawFileName) ?? rawFileName)
                .replacingOccurrences(of: "\\", with: "/")
                .split(separator: "/")
                .last
                .map(String.init)
                ?? rawFileName
        )
        guard !stem.isEmpty else { return nil }

        if let exact = media.first(where: { LibrarySearch.normalize($0.listLabel) == stem }) {
            return exact.id
        }
        if let pathExact = media.first(where: {
            LibrarySearch.normalize(($0.fileName as NSString).deletingPathExtension) == stem
        }) {
            return pathExact.id
        }
        if let contains = media.first(where: {
            let label = LibrarySearch.normalize($0.listLabel)
            return label == stem || (stem.count > 4 && label.contains(stem))
        }) {
            return contains.id
        }
        if let fuzzy = media.first(where: {
            mediaStemMatchesReference(stem, catalogStem: LibrarySearch.normalize($0.listLabel))
                || mediaStemMatchesReference(
                    stem,
                    catalogStem: LibrarySearch.normalize(($0.fileName as NSString).deletingPathExtension)
                )
        }) {
            return fuzzy.id
        }
        return nil
    }

    static func applyMediaLinks(
        to lyric: inout LyricDocument,
        defaultBackgroundFileName: String?,
        slideBackgroundFileNames: [String?],
        referencedFileNames: Set<String>,
        fileMap: [String: UUID],
        catalog: [MediaAsset] = []
    ) {
        guard !fileMap.isEmpty else { return }

        let sanitizedReferences = ProPresenterPresentationParser.sanitizeReferencedMediaNames(
            Array(referencedFileNames),
            catalogLabels: catalog.map(\.listLabel)
        )

        func assetID(for fileName: String?) -> UUID? {
            guard let fileName else { return nil }
            return resolveAssetID(for: fileName, fileMap: fileMap)
        }

        var slides = lyric.storedSlides.isEmpty ? lyric.slides : lyric.storedSlides
        for slideIndex in slides.indices {
            let fileName = slideIndex < slideBackgroundFileNames.count
                ? slideBackgroundFileNames[slideIndex]
                : nil
            if let id = assetID(for: fileName) {
                slides[slideIndex].backgroundMediaAssetID = id
                if slides[slideIndex].importedBackgroundMediaAssetID == nil {
                    slides[slideIndex].importedBackgroundMediaAssetID = id
                }
            }
        }
        lyric.storedSlides = slides

        if let defaultID = assetID(for: defaultBackgroundFileName) {
            lyric.defaultBackgroundMediaAssetID = defaultID
            if lyric.importedDefaultBackgroundMediaAssetID == nil {
                lyric.importedDefaultBackgroundMediaAssetID = defaultID
            }
        } else if let firstSlideID = slides.compactMap(\.backgroundMediaAssetID).first {
            lyric.defaultBackgroundMediaAssetID = firstSlideID
            if lyric.importedDefaultBackgroundMediaAssetID == nil {
                lyric.importedDefaultBackgroundMediaAssetID = firstSlideID
            }
        }

        lyric.proPresenterDefaultBackgroundFileName = defaultBackgroundFileName
        lyric.proPresenterSlideBackgroundFileNames = slideBackgroundFileNames
        lyric.proPresenterReferencedMediaNames = sanitizedReferences

        var linkedIDs: [UUID] = []
        for name in sanitizedReferences {
            if let id = assetID(for: name) {
                linkedIDs.append(id)
            }
        }
        for id in slides.compactMap(\.backgroundMediaAssetID) {
            linkedIDs.append(id)
        }
        if let defaultID = lyric.defaultBackgroundMediaAssetID {
            linkedIDs.append(defaultID)
        }
        lyric.rebuildAttachedMediaAssetIDs(using: fileMap)
    }

    /// Best-effort match when persisted ProPresenter links are missing (e.g. after an older import).
    static func guessMedia(for lyric: LyricDocument, in media: [MediaAsset]) -> [MediaAsset] {
        let title = LibrarySearch.normalize(lyric.title)
        guard !title.isEmpty else { return [] }

        let matches = media.filter { asset in
            let label = LibrarySearch.normalize(asset.listLabel)
            guard !label.isEmpty else { return false }
            return label == title || label.contains(title) || title.contains(label)
        }
        return matches
    }

    /// Re-applies ProPresenter name hints after media library changes (e.g. on launch).
    static func relinkStoredReferences(in lyric: inout LyricDocument, media: [MediaAsset]) {
        guard !lyric.proPresenterReferencedMediaNames.isEmpty else { return }

        let fileMap = fileNameMap(from: media)
        var referenced = Set(lyric.proPresenterReferencedMediaNames)

        if let defaultName = lyric.proPresenterDefaultBackgroundFileName {
            referenced.insert(defaultName)
        }
        for name in lyric.proPresenterSlideBackgroundFileNames where name != nil {
            if let name { referenced.insert(name) }
        }

        applyMediaLinks(
            to: &lyric,
            defaultBackgroundFileName: lyric.proPresenterDefaultBackgroundFileName,
            slideBackgroundFileNames: lyric.proPresenterSlideBackgroundFileNames,
            referencedFileNames: referenced,
            fileMap: fileMap,
            catalog: media
        )
    }
}