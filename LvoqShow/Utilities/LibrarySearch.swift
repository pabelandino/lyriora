//
//  LibrarySearch.swift
//  Lyriora
//

import Foundation

enum LibrarySearch {
    static func matches(_ query: String, in text: String) -> Bool {
        let normalizedQuery = normalize(query)
        guard !normalizedQuery.isEmpty else { return true }

        let normalizedText = normalize(text)
        return normalizedText.contains(normalizedQuery)
    }

    static func normalize(_ text: String) -> String {
        text
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    static func queryWords(_ query: String) -> [String] {
        normalize(query)
            .split(whereSeparator: \.isWhitespace)
            .map(String.init)
            .filter { !$0.isEmpty }
    }
}

extension MediaAsset {
    func matchesSearch(_ query: String) -> Bool {
        LibrarySearch.matches(query, in: listLabel)
    }
}

extension LyricDocument {
    var searchableText: String {
        var parts = [title, content]

        for section in sourceSections {
            parts.append(section.tag.interfaceName)
            parts.append(section.tag.displayName)
            parts.append(section.tag.spanishName)
            parts.append(section.tag.portugueseName)
            parts.append(contentsOf: section.lines)
        }

        for slide in slides {
            parts.append(slide.text)
        }

        return parts.joined(separator: "\n")
    }

    func matchesSearch(_ query: String) -> Bool {
        guard !LibrarySearch.normalize(query).isEmpty else { return true }

        if LibrarySearch.matches(query, in: title) {
            return true
        }

        if searchMatchHighlight(matching: query) != nil {
            return true
        }

        let haystack = LibrarySearch.normalize(searchableText)
        let queryWords = LibrarySearch.queryWords(query)

        if queryWords.count > 1 {
            return queryWords.allSatisfy { haystack.contains($0) }
        }

        return haystack.contains(LibrarySearch.normalize(query))
    }

    func searchMatchSnippet(matching query: String) -> String? {
        searchMatchHighlight(matching: query)?.snippet
    }

    func searchMatchHighlight(matching query: String) -> LibrarySearchHighlight? {
        guard !LibrarySearch.normalize(query).isEmpty else { return nil }

        for slide in slides {
            if let highlight = highlight(in: slide.text, query: query) {
                return highlight
            }
        }

        for section in sourceSections {
            for line in section.lines {
                if let highlight = highlight(in: line, query: query) {
                    return highlight
                }
            }

            let sectionLabel = section.tag.interfaceName
            if let highlight = highlight(in: sectionLabel, query: query) {
                return highlight
            }
        }

        if let highlight = highlight(in: content, query: query) {
            return highlight
        }

        if let highlight = highlight(in: title, query: query) {
            return highlight
        }

        return nil
    }

    private func highlight(in text: String, query: String) -> LibrarySearchHighlight? {
        let collapsed = text
            .replacingOccurrences(of: "\n", with: " ")
            .replacingOccurrences(of: "  ", with: " ")

        if let matchRange = LibrarySearch.rangeOfQuery(query, in: collapsed) {
            return LibrarySearch.snippet(around: matchRange, in: collapsed)
        }

        guard let matchRange = LibrarySearch.rangeOfQuery(query, in: text) else { return nil }
        return LibrarySearch.snippet(around: matchRange, in: text)
    }
}
