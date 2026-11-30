//
//  MarkdownLyricParser.swift
//  Lyriora
//

import Foundation

enum MarkdownLyricParser {
    static func parse(_ markdown: String, styleProfile: LyricStyleProfile = .default) -> LyricImportResult {
        let normalized = markdown
            .replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !normalized.isEmpty else {
            return LyricImportResult(
                title: nil,
                sections: [],
                slides: [],
                language: .unknown,
                warnings: ["Empty content"]
            )
        }

        let stripped = stripInlineMarkdown(normalized)
        let sectionResult = LyricImportParser.parseSections(stripped)
        let slides = sectionResult.sections.isEmpty
            ? LyricSlideLayoutEngine.makeSlides(from: [], style: styleProfile.defaultStyle)
            : LyricSlideLayoutEngine.makeSlides(from: sectionResult.sections, style: styleProfile.defaultStyle)

        return LyricImportResult(
            title: sectionResult.title,
            sections: sectionResult.sections,
            slides: LyricSlideMetadataPreservation.applySectionTags(from: sectionResult.sections, to: slides),
            language: sectionResult.language,
            warnings: sectionResult.warnings
        )
    }

    private static func stripInlineMarkdown(_ text: String) -> String {
        text
            .replacingOccurrences(of: "**", with: "")
            .replacingOccurrences(of: "__", with: "")
            .replacingOccurrences(of: "*", with: "")
            .replacingOccurrences(of: "_", with: "")
            .replacingOccurrences(of: "`", with: "")
    }
}