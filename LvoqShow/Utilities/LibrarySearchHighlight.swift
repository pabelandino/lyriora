//
//  LibrarySearchHighlight.swift
//  Lyriora
//

import Foundation
import SwiftUI

struct LibrarySearchHighlight: Equatable, Sendable {
    let snippet: String
    let matchRange: Range<String.Index>?
}

extension LibrarySearch {
    static func rangeOfQuery(_ query: String, in text: String) -> Range<String.Index>? {
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !normalize(trimmedQuery).isEmpty else { return nil }

        if let phraseRange = text.range(
            of: trimmedQuery,
            options: [.caseInsensitive, .diacriticInsensitive]
        ) {
            return phraseRange
        }

        let words = queryWords(trimmedQuery)
        guard words.count > 1 else { return nil }

        return rangeOfConsecutiveWords(words, in: text)
    }

    private static func rangeOfConsecutiveWords(_ words: [String], in text: String) -> Range<String.Index>? {
        guard let firstWord = words.first,
              let firstRange = text.range(of: firstWord, options: [.caseInsensitive, .diacriticInsensitive])
        else {
            return nil
        }

        var searchRange = firstRange.upperBound..<text.endIndex
        var lastEnd = firstRange.upperBound

        for word in words.dropFirst() {
            guard let wordRange = text.range(
                of: word,
                options: [.caseInsensitive, .diacriticInsensitive],
                range: searchRange,
                locale: .current
            ) else {
                return nil
            }

            let gap = text[firstRange.upperBound..<wordRange.lowerBound]
            if gap.count > 60, gap.contains(where: { $0.isNewline }) {
                return nil
            }

            lastEnd = wordRange.upperBound
            searchRange = wordRange.upperBound..<text.endIndex
        }

        return firstRange.lowerBound..<lastEnd
    }

    static func snippet(
        around matchRange: Range<String.Index>,
        in text: String,
        contextPadding: Int = 42
    ) -> LibrarySearchHighlight {
        let startOffset = text.distance(from: text.startIndex, to: matchRange.lowerBound)
        let snippetStartOffset = max(0, startOffset - contextPadding)
        let snippetStart = text.index(text.startIndex, offsetBy: snippetStartOffset)

        let endOffset = text.distance(from: text.startIndex, to: matchRange.upperBound)
        let snippetEndOffset = min(text.count, endOffset + contextPadding)
        let snippetEnd = text.index(text.startIndex, offsetBy: snippetEndOffset)

        var snippet = String(text[snippetStart..<snippetEnd])
            .replacingOccurrences(of: "\n", with: " ")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if snippetStartOffset > 0 {
            snippet = "…" + snippet
        }
        if snippetEndOffset < text.count {
            snippet += "…"
        }

        let matchStartInSnippet: String.Index
        if snippetStartOffset > 0 {
            let offset = text.distance(from: snippetStart, to: matchRange.lowerBound) + 1
            matchStartInSnippet = snippet.index(snippet.startIndex, offsetBy: min(offset, snippet.count))
        } else {
            let offset = text.distance(from: snippetStart, to: matchRange.lowerBound)
            matchStartInSnippet = snippet.index(snippet.startIndex, offsetBy: min(offset, snippet.count))
        }

        let matchLength = text.distance(from: matchRange.lowerBound, to: matchRange.upperBound)
        let matchEndInSnippet = snippet.index(matchStartInSnippet, offsetBy: min(matchLength, snippet.distance(from: matchStartInSnippet, to: snippet.endIndex)), limitedBy: snippet.endIndex) ?? snippet.endIndex
        let rangeInSnippet = matchStartInSnippet..<matchEndInSnippet

        return LibrarySearchHighlight(snippet: snippet, matchRange: rangeInSnippet)
    }
}