//
//  LyricSlideTextSpan.swift
//  LvoqShow
//

import Foundation

/// Locates the lyric passage that a slide animates inside the editor's raw text.
enum LyricSlideTextSpan {
    static func range(of slide: LyricSlide, in rawContent: String, slides: [LyricSlide]) -> Range<String.Index>? {
        let ordered = slides.sorted { $0.order < $1.order }
        var cursor = rawContent.startIndex

        for candidate in ordered {
            guard let match = firstMatch(of: candidate, in: rawContent, from: cursor) else {
                if candidate.id == slide.id { return nil }
                continue
            }
            if candidate.id == slide.id {
                return match
            }
            cursor = match.upperBound
        }
        return nil
    }

    private static func firstMatch(of slide: LyricSlide, in rawContent: String, from start: String.Index) -> Range<String.Index>? {
        let search = start..<rawContent.endIndex
        guard !search.isEmpty else { return nil }

        for needle in needles(for: slide) {
            if let range = rawContent.range(
                of: needle,
                options: [.caseInsensitive, .diacriticInsensitive],
                range: search
            ) {
                return range
            }
        }
        return nil
    }

    private static func needles(for slide: LyricSlide) -> [String] {
        let display = SlideTextMarkup.displayText(for: slide.text)
        let lines = LyricImportParser.lines(from: display)
        var needles: [String] = []

        func append(_ value: String) {
            let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
            guard trimmed.count >= 2, !needles.contains(trimmed) else { return }
            needles.append(trimmed)
        }

        append(display)
        append(lines.joined(separator: "\n"))
        append(lines.joined(separator: " "))
        return needles
    }
}
