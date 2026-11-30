//
//  HighlightedSearchSnippetText.swift
//  Lyriora
//

import SwiftUI

struct HighlightedSearchSnippetText: View {
    let highlight: LibrarySearchHighlight
    var baseFont: Font = .caption2
    var baseColor: Color = .white.opacity(0.88)
    var matchColor: Color = .yellow.opacity(0.95)
    var matchWeight: Font.Weight = .bold

    var body: some View {
        Group {
            if let matchRange = highlight.matchRange,
               highlight.snippet.indices.contains(matchRange.lowerBound) {
                let before = String(highlight.snippet[..<matchRange.lowerBound])
                let match = String(highlight.snippet[matchRange])
                let after = String(highlight.snippet[matchRange.upperBound...])

                (Text(before) + Text(match).fontWeight(matchWeight).foregroundColor(matchColor) + Text(after))
            } else {
                Text(highlight.snippet)
            }
        }
        .font(baseFont)
        .foregroundStyle(baseColor)
        .lineLimit(2)
    }
}