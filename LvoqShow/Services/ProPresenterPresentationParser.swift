//
//  ProPresenterPresentationParser.swift
//  Lyriora
//

import Foundation

struct ProPresenterPresentationCue: Sendable, Equatable {
    enum Kind: Sendable, Equatable {
        case lyrics
        case lowerThirdLabel(String)
        case blank(String)
        case mediaFile(String)
        case other(String)
    }

    let kind: Kind
    var displayName: String {
        switch kind {
        case .lyrics:
            "Lyrics"
        case .lowerThirdLabel(let name), .blank(let name), .other(let name):
            name
        case .mediaFile(let name):
            name
        }
    }
}

struct ProPresenterParsedPresentation: Sendable {
    var lyricSlides: [RichTextSlide]
    var defaultBackgroundMediaFileName: String?
    var presentationCues: [ProPresenterPresentationCue]

    var hasImportableContent: Bool {
        !lyricSlides.isEmpty
            || defaultBackgroundMediaFileName != nil
            || presentationCues.contains {
                switch $0.kind {
                case .mediaFile, .blank:
                    true
                default:
                    false
                }
            }
    }

    init(
        lyricSlides: [RichTextSlide],
        defaultBackgroundMediaFileName: String?,
        presentationCues: [ProPresenterPresentationCue] = []
    ) {
        self.lyricSlides = lyricSlides
        self.defaultBackgroundMediaFileName = defaultBackgroundMediaFileName
        self.presentationCues = presentationCues
    }
}

enum ProPresenterPresentationParser {
    private static let mediaPathPattern = #"Media/Assets/([^\x00\x01-\x1f"\\]+)"#
    private static let alternateMediaPathPattern = #"(?i)Media/(?:Assets/)?([^\x00\x01-\x1f"\\]+\.(?:mov|mp4|m4v|mp3|wav|aiff|aac|jpg|jpeg|png|heic|gif|webp|tif|tiff))"#
    private static let trustedMediaExtensions = [
        "mov", "mp4", "m4v", "mp3", "wav", "aiff", "aac", "jpg", "jpeg", "png", "heic", "gif", "webp", "tif", "tiff",
    ]

    static func presentationTitle(fromArchiveName fileName: String) -> String {
        let base = (fileName as NSString).deletingPathExtension
        if let match = base.range(of: #"^\d+_"#, options: .regularExpression) {
            return base[match.upperBound...]
                .replacingOccurrences(of: "_", with: " ")
                .trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return base.replacingOccurrences(of: "_", with: " ")
    }

    static func parsePresentation(fromPresentationAt fileURL: URL) -> ProPresenterParsedPresentation {
        guard let data = try? Data(contentsOf: fileURL, options: [.mappedIfSafe]) else {
            return ProPresenterParsedPresentation(lyricSlides: [], defaultBackgroundMediaFileName: nil, presentationCues: [])
        }
        return parsePresentation(fromPresentationData: data)
    }

    static func parsePresentation(fromPresentationData data: Data) -> ProPresenterParsedPresentation {
        let cues = presentationCues(in: data)
        var slides = lyricRichSlides(fromPresentationData: data, cues: cues)
        if let first = cues.first, case .blank(let label) = first.kind {
            let blank = RichTextSlide(
                text: "",
                style: .default,
                wordFontSizeOverrides: [],
                proPresenterBackgroundMediaFileName: nil,
                proPresenterLabel: label
            )
            slides.insert(blank, at: 0)
        }
        let defaultBackground = firstMediaFileName(in: data, range: data.startIndex..<data.endIndex)
        return ProPresenterParsedPresentation(
            lyricSlides: slides,
            defaultBackgroundMediaFileName: defaultBackground,
            presentationCues: cues
        )
    }

    static func lyricRichSlides(fromPresentationAt fileURL: URL) -> [RichTextSlide] {
        parsePresentation(fromPresentationAt: fileURL).lyricSlides
    }

    static func referencedMediaFileNames(at fileURL: URL, archiveMediaEntryNames: [String] = []) -> Set<String> {
        guard let data = try? Data(contentsOf: fileURL, options: [.mappedIfSafe]) else {
            return []
        }
        return referencedMediaFileNames(inPresentationData: data, archiveMediaEntryNames: archiveMediaEntryNames)
    }

    static func lyricRichSlides(fromPresentationData data: Data) -> [RichTextSlide] {
        lyricRichSlides(fromPresentationData: data, cues: presentationCues(in: data))
    }

    private static func lyricRichSlides(
        fromPresentationData data: Data,
        cues: [ProPresenterPresentationCue]
    ) -> [RichTextSlide] {
        let lyricLabels = lyricSlideLabels(from: cues)
        let marker = Data("Lyrics".utf8)
        let rtfPrefix = Data("{\\rtf1".utf8)
        let rtfEnd = Data("?5~?".utf8)

        var slides: [RichTextSlide] = []
        var searchStart = data.startIndex
        var lyricsIndex = 0

        while let lyricsRange = data.range(of: marker, in: searchStart..<data.endIndex) {
            let after = lyricsRange.upperBound
            guard let rtfStart = data.range(of: rtfPrefix, in: after..<data.endIndex) else {
                searchStart = lyricsRange.upperBound
                continue
            }

            let slice = data[rtfStart.lowerBound...]
            guard let end = slice.range(of: rtfEnd) else {
                searchStart = lyricsRange.upperBound
                continue
            }

            let rtfData = Data(slice[..<end.lowerBound])
            var slide = RTFLyricBridge.slide(fromRTFData: rtfData)
                ?? RichTextSlide(
                    text: "",
                    style: .default,
                    wordFontSizeOverrides: []
                )

            let nextLyrics = data.range(of: marker, in: end.upperBound..<data.endIndex)
            let afterWindowEnd = nextLyrics?.lowerBound ?? data.endIndex
            let afterWindow = data[end.upperBound..<afterWindowEnd]
            let beforeWindow = data[searchStart..<lyricsRange.lowerBound]

            slide.proPresenterBackgroundMediaFileName =
                firstMediaFileName(in: Data(afterWindow))
                ?? firstMediaFileName(in: Data(beforeWindow))

            RTFLyricBridge.applyProPresenterLayoutHeuristics(
                to: &slide.style,
                hasBackgroundMediaCue: slide.proPresenterBackgroundMediaFileName != nil
            )

            if slide.proPresenterBackgroundMediaFileName != nil,
               slide.style.verticalAlignment == .top,
               !slide.text.hasPrefix("::layout:") {
                slide.text = "::layout:top::\n\(slide.text)"
            }

            RTFLyricBridge.applyLayoutOverrides(from: slide.text, to: &slide.style)

            if lyricsIndex < lyricLabels.count {
                slide.proPresenterLabel = lyricLabels[lyricsIndex]
            }
            lyricsIndex += 1

            slides.append(slide)
            searchStart = end.upperBound
        }

        return slides
    }

    /// Reads ProPresenter cue names from the protobuf length-prefixed fields after slide UUIDs.
    static func presentationCues(in data: Data) -> [ProPresenterPresentationCue] {
        var cues: [ProPresenterPresentationCue] = []
        let uuidBodyPattern = try? NSRegularExpression(
            pattern: #"[0-9A-F]{8}-[0-9A-F]{4}-[0-9A-F]{4}-[0-9A-F]{4}-[0-9A-F]{12}"#,
            options: [.caseInsensitive]
        )
        var search = data.startIndex

        while search < data.endIndex {
            guard let dollar = data.range(of: Data("$".utf8), in: search..<data.endIndex) else { break }
            let uuidStart = dollar.upperBound
            let uuidEnd = data.index(uuidStart, offsetBy: 36, limitedBy: data.endIndex) ?? data.endIndex
            guard uuidEnd < data.endIndex else {
                search = dollar.upperBound
                continue
            }
            let uuidLatin1 = String(data: data[uuidStart..<uuidEnd], encoding: .ascii) ?? ""
            let uuidRange = NSRange(uuidLatin1.startIndex..<uuidLatin1.endIndex, in: uuidLatin1)
            guard let uuidBodyPattern,
                  uuidBodyPattern.firstMatch(in: uuidLatin1, range: uuidRange) != nil else {
                search = dollar.upperBound
                continue
            }

            let tagIndex = uuidEnd
            guard tagIndex < data.endIndex, data[tagIndex] == 0x12 else {
                search = dollar.upperBound
                continue
            }

            let lengthIndex = data.index(after: tagIndex)
            guard lengthIndex < data.endIndex else { break }
            let length = Int(data[lengthIndex])
            guard length > 0, length <= 96 else {
                search = dollar.upperBound
                continue
            }

            let nameStart = data.index(after: lengthIndex)
            let nameEnd = data.index(nameStart, offsetBy: length, limitedBy: data.endIndex)
            guard let nameEnd else {
                search = dollar.upperBound
                continue
            }

            let rawName = String(data: data[nameStart..<nameEnd], encoding: .utf8)
                ?? String(data: data[nameStart..<nameEnd], encoding: .isoLatin1)
                ?? ""
            let name = rawName.trimmingCharacters(in: .whitespacesAndNewlines)
            guard let cue = presentationCue(fromProtobufName: name) else {
                search = nameEnd
                continue
            }
            cues.append(cue)
            search = nameEnd
        }

        return cues
    }

    static func lyricSlideLabels(from cues: [ProPresenterPresentationCue]) -> [String] {
        var labels: [String] = []
        var index = cues.startIndex
        while index < cues.endIndex {
            let cue = cues[index]
            switch cue.kind {
            case .lyrics:
                let label: String
                let next = cues.index(after: index)
                if next < cues.endIndex, case .lowerThirdLabel(let shapeName) = cues[next].kind {
                    label = shapeName
                    index = cues.index(after: next)
                } else {
                    label = "Lyrics"
                    index = next
                }
                labels.append(label)
            case .blank, .lowerThirdLabel, .mediaFile, .other:
                index = cues.index(after: index)
            }
        }
        return labels
    }

    static func mediaFileNames(from cues: [ProPresenterPresentationCue]) -> [String] {
        cues.compactMap { cue in
            guard case .mediaFile(let name) = cue.kind else { return nil }
            return name
        }
    }

    private static func presentationCue(fromProtobufName raw: String) -> ProPresenterPresentationCue? {
        guard !raw.isEmpty else { return nil }
        let cleaned = raw
            .replacingOccurrences(of: "\u{0B}", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if cleaned == "Lyrics" {
            return ProPresenterPresentationCue(kind: .lyrics)
        }

        if let media = normalizeMediaAssetFileName(cleaned) {
            return ProPresenterPresentationCue(kind: .mediaFile(media))
        }

        if !isHumanReadableCueName(cleaned) {
            return nil
        }

        if cleaned.caseInsensitiveCompare("En blanco") == .orderedSame
            || cleaned.caseInsensitiveCompare("Blank") == .orderedSame {
            return ProPresenterPresentationCue(kind: .blank(cleaned))
        }

        if cleaned.contains("Lower 3rd") || cleaned.contains("Shape") {
            return ProPresenterPresentationCue(kind: .lowerThirdLabel(cleaned))
        }

        return ProPresenterPresentationCue(kind: .other(cleaned))
    }

    private static func isHumanReadableCueName(_ raw: String) -> Bool {
        guard raw.count >= 2, raw.count <= 80 else { return false }
        if raw.contains("$"), raw.contains("-") { return false }
        if raw.lowercased().hasPrefix("media/") { return false }
        if raw.contains("file://") { return false }
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: " '-_.()"))
        return raw.unicodeScalars.contains(where: { CharacterSet.letters.contains($0) })
            && raw.unicodeScalars.allSatisfy { allowed.contains($0) || $0 == "\u{00A0}" }
    }

    static func lyricTexts(fromPresentationData data: Data) -> [String] {
        lyricRichSlides(fromPresentationData: data).map(\.text)
    }

    static func referencedMediaFileNames(inPresentationData data: Data) -> Set<String> {
        referencedMediaFileNames(inPresentationData: data, archiveMediaEntryNames: [])
    }

    static func referencedMediaFileNames(
        inPresentationData data: Data,
        archiveMediaEntryNames: [String] = []
    ) -> Set<String> {
        let latin1 = String(data: data, encoding: .isoLatin1) ?? ""
        var names = Set<String>()

        for pattern in [mediaPathPattern, alternateMediaPathPattern] {
            guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { continue }
            let range = NSRange(latin1.startIndex..<latin1.endIndex, in: latin1)
            for match in regex.matches(in: latin1, range: range) {
                guard match.numberOfRanges > 1,
                      let fileRange = Range(match.range(at: 1), in: latin1) else { continue }
                if let normalized = normalizeMediaAssetFileName(String(latin1[fileRange])) {
                    names.insert(normalized)
                }
            }
        }

        names.formUnion(mediaNamesContainedInPresentation(data, candidateEntryNames: archiveMediaEntryNames))
        names.formUnion(mediaFileNames(from: presentationCues(in: data)))
        return Set(
            sanitizeReferencedMediaNames(
                Array(names),
                archiveMediaEntryNames: archiveMediaEntryNames
            )
        )
    }

    /// Filters protobuf noise and keeps names tied to real archive/catalog media.
    static func sanitizeReferencedMediaNames(
        _ names: [String],
        archiveMediaEntryNames: [String] = [],
        catalogLabels: [String] = []
    ) -> [String] {
        let archiveStems = Set(archiveMediaEntryNames.compactMap { mediaStem(for: $0) })
        let catalogStems = Set(catalogLabels.map { LibrarySearch.normalize($0) }.filter { !$0.isEmpty })

        var byStem: [String: String] = [:]
        for raw in names {
            guard let canonical = canonicalReferenceName(raw) else { continue }
            let stem = mediaStem(for: canonical)
            guard !stem.isEmpty else { continue }

            let trustedByArchive = archiveStems.contains(stem)
                || archiveMediaEntryNames.contains {
                    let entryStem = mediaStem(for: $0)
                    return entryStem == stem
                        || ProPresenterMediaLinking.mediaStemMatchesReference(stem, catalogStem: entryStem)
                }
            let trustedByCatalog = catalogStems.contains(stem)
            let allowed = archiveMediaEntryNames.isEmpty
                ? isPlausibleMediaFileName(canonical)
                : (trustedByArchive || trustedByCatalog)

            guard allowed else { continue }

            if let existing = byStem[stem] {
                if canonical.count > existing.count {
                    byStem[stem] = canonical
                }
            } else {
                byStem[stem] = canonical
            }
        }

        return byStem.values.sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
    }

    static func isPlausibleMediaFileName(_ raw: String) -> Bool {
        guard let canonical = canonicalReferenceName(raw) else { return false }
        let base = (canonical as NSString).lastPathComponent
        let stem = (base as NSString).deletingPathExtension
        guard stem.count >= 3, stem.count <= 96 else { return false }
        guard !base.contains("%") else { return false }
        guard let first = stem.unicodeScalars.first, CharacterSet.letters.contains(first) else { return false }
        if stem.range(of: #"^\d"#, options: .regularExpression) != nil { return false }
        if stem.contains("...") { return false }
        let ext = (base as NSString).pathExtension.lowercased()
        return trustedMediaExtensions.contains(ext)
    }

    static func canonicalReferenceName(_ raw: String) -> String? {
        let decoded = raw.removingPercentEncoding ?? raw
        let trimmed = decoded.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        return normalizeMediaAssetFileName(trimmed) ?? normalizeMediaAssetFileName((trimmed as NSString).lastPathComponent)
    }

    static func mediaStem(for fileName: String) -> String {
        let base = (fileName as NSString).lastPathComponent
        return LibrarySearch.normalize((base as NSString).deletingPathExtension)
    }

    /// Matches archive filenames that appear verbatim in the presentation binary (common for .mov cues).
    static func mediaNamesContainedInPresentation(_ data: Data, candidateEntryNames: [String]) -> Set<String> {
        guard !candidateEntryNames.isEmpty else { return [] }
        let latin1 = String(data: data, encoding: .isoLatin1)?.lowercased() ?? ""
        guard !latin1.isEmpty else { return [] }

        var found = Set<String>()
        for raw in candidateEntryNames {
            let normalized = normalizeMediaAssetFileName(raw) ?? raw
            let baseName = (normalized as NSString).lastPathComponent
            let needles = [
                normalized.lowercased(),
                baseName.lowercased(),
                LibrarySearch.normalize(normalized),
                LibrarySearch.normalize(baseName),
            ].filter { !$0.isEmpty }

            if needles.contains(where: { latin1.contains($0) }) {
                if let canonical = normalizeMediaAssetFileName(baseName) ?? normalizeMediaAssetFileName(normalized) {
                    found.insert(canonical)
                }
            }
        }
        return found
    }

    static func firstMediaFileName(in data: Data) -> String? {
        firstMediaFileName(in: data, range: data.startIndex..<data.endIndex)
    }

    private static func firstMediaFileName(in data: Data, range: Range<Data.Index>) -> String? {
        let slice = data[range]
        let latin1 = String(data: slice, encoding: .isoLatin1) ?? ""
        guard let regex = try? NSRegularExpression(pattern: mediaPathPattern, options: [.caseInsensitive]) else {
            return nil
        }
        let nsRange = NSRange(latin1.startIndex..<latin1.endIndex, in: latin1)
        guard let match = regex.firstMatch(in: latin1, range: nsRange),
              match.numberOfRanges > 1,
              let fileRange = Range(match.range(at: 1), in: latin1) else {
            return nil
        }
        return normalizeMediaAssetFileName(String(latin1[fileRange]))
    }

    static func normalizeMediaAssetFileName(_ raw: String) -> String? {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }

        let extensions = ["mov", "mp4", "m4v", "mp3", "wav", "aiff", "aac", "jpg", "jpeg", "png", "heic", "gif", "webp", "tif", "tiff"]

        let pattern = #"^([\p{L}\p{N}_. \-%]+\.(?:mov|mp4|m4v|mp3|wav|aiff|aac|jpg|jpeg|png|heic|gif|webp|tif|tiff))"#
        if let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) {
            let range = NSRange(trimmed.startIndex..<trimmed.endIndex, in: trimmed)
            if let match = regex.firstMatch(in: trimmed, range: range),
               match.numberOfRanges > 1,
               let capture = Range(match.range(at: 1), in: trimmed) {
                return String(trimmed[capture])
            }
        }

        let lowered = trimmed.lowercased()
        guard let match = extensions.first(where: { lowered.hasSuffix(".\($0)") }) else {
            return nil
        }
        let suffix = ".\(match)"
        guard let suffixRange = trimmed.range(of: suffix, options: [.caseInsensitive, .backwards]) else {
            return nil
        }

        var start = trimmed.startIndex
        if let slash = trimmed[..<suffixRange.lowerBound].lastIndex(of: "/") {
            start = trimmed.index(after: slash)
        }
        let candidate = String(trimmed[start..<suffixRange.upperBound]).trimmingCharacters(in: .whitespacesAndNewlines)
        guard !candidate.isEmpty else { return nil }
        return candidate
    }
}