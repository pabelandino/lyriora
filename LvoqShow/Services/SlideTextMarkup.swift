//
//  SlideTextMarkup.swift
//  LvoqShow
//

import Foundation

/// Lightweight markup for slide text (Markdown-adjacent layout hints).
enum SlideTextMarkup {
    private static let layoutPattern = #"^::layout:([a-z-]+)::\s*\n?"#

    static func stripLayoutDirective(from text: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: layoutPattern, options: [.caseInsensitive]) else {
            return text
        }
        let range = NSRange(text.startIndex..<text.endIndex, in: text)
        return regex.stringByReplacingMatches(in: text, range: range, withTemplate: "")
    }

    static func layoutOverrides(from text: String) -> (horizontal: PresentationTextHorizontalAlignment?, vertical: PresentationTextVerticalAlignment?) {
        guard let regex = try? NSRegularExpression(pattern: layoutPattern, options: [.caseInsensitive]),
              let match = regex.firstMatch(in: text, range: NSRange(text.startIndex..<text.endIndex, in: text)),
              match.numberOfRanges > 1,
              let tokenRange = Range(match.range(at: 1), in: text) else {
            return (nil, nil)
        }

        let token = String(text[tokenRange]).lowercased()
        switch token {
        case "top", "top-center", "top-center-center":
            return (.center, .top)
        case "top-left":
            return (.leading, .top)
        case "top-right":
            return (.trailing, .top)
        case "bottom", "bottom-center":
            return (.center, .bottom)
        case "left", "center-left":
            return (.leading, .center)
        case "right", "center-right":
            return (.trailing, .center)
        case "center", "middle":
            return (.center, .center)
        default:
            return (nil, nil)
        }
    }

    static func displayText(for slideText: String) -> String {
        stripLayoutDirective(from: slideText).trimmingCharacters(in: .whitespacesAndNewlines)
    }
}