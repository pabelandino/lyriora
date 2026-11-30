//
//  LyricDocument.swift
//  Lyriora
//

import Foundation

struct LyricDocument: Identifiable, Codable, Equatable, Sendable {
    let id: UUID
    var title: String
    var content: String
    var storedSlides: [LyricSlide]
    var sourceSections: [LyricSectionSource]
    var styleProfile: LyricStyleProfile
    var language: LyricLanguage
    var colorSeed: UInt64
    var createdAt: Date
    var updatedAt: Date
    var simplePlayProjectID: UUID?
    var simplePlayProjectName: String?
    /// Song-level default background when slides do not specify their own cue.
    var defaultBackgroundMediaAssetID: UUID?
    /// Original imported default background (restore target).
    var importedDefaultBackgroundMediaAssetID: UUID?
    /// Distinct media assets referenced by this song's slide cues (persisted for library scoping).
    var attachedMediaAssetIDs: [UUID]
    /// Raw ProPresenter media file names (for relinking after import).
    var proPresenterReferencedMediaNames: [String]
    var proPresenterDefaultBackgroundFileName: String?
    var proPresenterSlideBackgroundFileNames: [String?]

    init(
        id: UUID = UUID(),
        title: String,
        content: String = "",
        storedSlides: [LyricSlide] = [],
        sourceSections: [LyricSectionSource] = [],
        styleProfile: LyricStyleProfile = .default,
        language: LyricLanguage = .unknown,
        colorSeed: UInt64 = UInt64.random(in: 0...UInt64.max),
        createdAt: Date = .now,
        updatedAt: Date = .now,
        simplePlayProjectID: UUID? = nil,
        simplePlayProjectName: String? = nil,
        defaultBackgroundMediaAssetID: UUID? = nil,
        importedDefaultBackgroundMediaAssetID: UUID? = nil,
        attachedMediaAssetIDs: [UUID] = [],
        proPresenterReferencedMediaNames: [String] = [],
        proPresenterDefaultBackgroundFileName: String? = nil,
        proPresenterSlideBackgroundFileNames: [String?] = []
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.storedSlides = storedSlides
        self.sourceSections = sourceSections
        self.styleProfile = styleProfile
        self.language = language
        self.colorSeed = colorSeed
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.simplePlayProjectID = simplePlayProjectID
        self.simplePlayProjectName = simplePlayProjectName
        self.defaultBackgroundMediaAssetID = defaultBackgroundMediaAssetID
        self.importedDefaultBackgroundMediaAssetID = importedDefaultBackgroundMediaAssetID
        self.attachedMediaAssetIDs = attachedMediaAssetIDs
        self.proPresenterReferencedMediaNames = proPresenterReferencedMediaNames
        self.proPresenterDefaultBackgroundFileName = proPresenterDefaultBackgroundFileName
        self.proPresenterSlideBackgroundFileNames = proPresenterSlideBackgroundFileNames
    }

    var slides: [LyricSlide] {
        if !storedSlides.isEmpty {
            return storedSlides.sorted { $0.order < $1.order }
        }
        return LyricImportParser.parseLegacyContent(content)
    }

    mutating func syncContentFromSlides() {
        if !sourceSections.isEmpty {
            content = LyricImportParser.rawText(from: sourceSections, language: language)
        } else if !storedSlides.isEmpty {
            let sections = LyricImportParser.sections(from: storedSlides)
            content = LyricImportParser.rawText(from: sections, language: language)
            sourceSections = sections
        } else {
            content = storedSlides
                .sorted { $0.order < $1.order }
                .map { slide in
                    let header = "[\(slide.tag.localizedName(for: language))]"
                    return "\(header)\n\(slide.text)"
                }
                .joined(separator: "\n\n---\n\n")
        }
        updatedAt = .now
    }

    enum CodingKeys: String, CodingKey {
        case id, title, content, storedSlides, sourceSections, styleProfile, language, colorSeed, createdAt, updatedAt
        case simplePlayProjectID, simplePlayProjectName, defaultBackgroundMediaAssetID, importedDefaultBackgroundMediaAssetID, attachedMediaAssetIDs
        case proPresenterReferencedMediaNames, proPresenterDefaultBackgroundFileName, proPresenterSlideBackgroundFileNames
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        content = try container.decode(String.self, forKey: .content)
        storedSlides = try container.decodeIfPresent([LyricSlide].self, forKey: .storedSlides) ?? []
        sourceSections = try container.decodeIfPresent([LyricSectionSource].self, forKey: .sourceSections) ?? []
        styleProfile = try container.decodeIfPresent(LyricStyleProfile.self, forKey: .styleProfile) ?? .default
        language = try container.decodeIfPresent(LyricLanguage.self, forKey: .language) ?? .unknown
        colorSeed = try container.decodeIfPresent(UInt64.self, forKey: .colorSeed) ?? UInt64.random(in: 0...UInt64.max)
        createdAt = try container.decodeIfPresent(Date.self, forKey: .createdAt) ?? .now
        updatedAt = try container.decodeIfPresent(Date.self, forKey: .updatedAt) ?? .now
        simplePlayProjectID = try container.decodeIfPresent(UUID.self, forKey: .simplePlayProjectID)
        simplePlayProjectName = try container.decodeIfPresent(String.self, forKey: .simplePlayProjectName)
        defaultBackgroundMediaAssetID = try container.decodeIfPresent(UUID.self, forKey: .defaultBackgroundMediaAssetID)
        importedDefaultBackgroundMediaAssetID = try container.decodeIfPresent(UUID.self, forKey: .importedDefaultBackgroundMediaAssetID)
        attachedMediaAssetIDs = try container.decodeIfPresent([UUID].self, forKey: .attachedMediaAssetIDs) ?? []
        proPresenterReferencedMediaNames = try container.decodeIfPresent([String].self, forKey: .proPresenterReferencedMediaNames) ?? []
        proPresenterDefaultBackgroundFileName = try container.decodeIfPresent(String.self, forKey: .proPresenterDefaultBackgroundFileName)
        proPresenterSlideBackgroundFileNames = try container.decodeIfPresent([String?].self, forKey: .proPresenterSlideBackgroundFileNames) ?? []

        if sourceSections.isEmpty, !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            sourceSections = LyricImportParser.parseSections(content).sections
        }

        if storedSlides.isEmpty, !sourceSections.isEmpty {
            storedSlides = LyricImportParser.makeSlides(
                from: sourceSections,
                style: styleProfile.defaultStyle
            )
            language = LyricImportParser.parseSections(content).language
        } else if storedSlides.isEmpty, !content.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            let parsed = LyricImportParser.parse(content, styleProfile: styleProfile)
            storedSlides = parsed.slides
            sourceSections = parsed.sections
            language = parsed.language
        }
    }
}

extension LyricDocument {
    mutating func mergeAttachedMedia(assetIDs: [UUID]) {
        var seen = Set(attachedMediaAssetIDs)
        for id in assetIDs where seen.insert(id).inserted {
            attachedMediaAssetIDs.append(id)
        }
    }

    mutating func refreshAttachedMediaAssetIDs() {
        let preserved = attachedMediaAssetIDs
        var ordered: [UUID] = []
        var seen = Set<UUID>()

        func append(_ id: UUID?) {
            guard let id, seen.insert(id).inserted else { return }
            ordered.append(id)
        }

        append(defaultBackgroundMediaAssetID)
        for slide in storedSlides.sorted(by: { $0.order < $1.order }) {
            append(slide.backgroundMediaAssetID)
        }
        for id in preserved {
            append(id)
        }
        attachedMediaAssetIDs = ordered
    }

    mutating func rebuildAttachedMediaAssetIDs(using fileMap: [String: UUID]) {
        var ordered: [UUID] = []
        var seen = Set<UUID>()

        func append(_ id: UUID?) {
            guard let id, seen.insert(id).inserted else { return }
            ordered.append(id)
        }

        append(defaultBackgroundMediaAssetID)
        for slide in storedSlides.sorted(by: { $0.order < $1.order }) {
            append(slide.backgroundMediaAssetID)
        }
        for name in proPresenterReferencedMediaNames {
            if let id = ProPresenterMediaLinking.resolveAssetID(for: name, fileMap: fileMap) {
                append(id)
            }
        }
        attachedMediaAssetIDs = ordered
    }

    var resolvedAttachedMediaAssetIDs: [UUID] {
        if !attachedMediaAssetIDs.isEmpty {
            return attachedMediaAssetIDs
        }
        var copy = self
        copy.refreshAttachedMediaAssetIDs()
        return copy.attachedMediaAssetIDs
    }

    var attachedMediaCount: Int {
        resolvedAttachedMediaAssetIDs.count
    }

    var hasAttachedMedia: Bool {
        attachedMediaCount > 0
    }

    var previewSnippet: String {
        let firstSlide = slides.first?.text ?? content
        return firstSlide
            .components(separatedBy: .newlines)
            .first?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    /// Rebuilds slide chunks from canonical sections using the current style and canvas size.
    func resolvedSlides(
        containerSize: CGSize = PresentationLayout.referenceCanvasSize,
        style: SlideTextStyle? = nil
    ) -> [LyricSlide] {
        let layoutStyle = style ?? styleProfile.defaultStyle
        guard !sourceSections.isEmpty else { return slides }

        let previousSlides = storedSlides.isEmpty
            ? slides
            : storedSlides.sorted { $0.order < $1.order }
        let rechunks = LyricImportParser.makeSlides(
            from: sourceSections,
            style: layoutStyle,
            containerSize: containerSize
        )
        let preserved = LyricSlideMetadataPreservation.apply(previousSlides: previousSlides, to: rechunks)
        return LyricSlideMetadataPreservation.applySectionTags(from: sourceSections, to: preserved)
    }
}
