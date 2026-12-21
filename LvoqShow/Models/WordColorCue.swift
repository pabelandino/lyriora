//
//  WordColorCue.swift
//  LvoqShow
//

import Foundation

/// One word's solid colors. The whole word uses a single color at a time.
struct WordColorCue: Codable, Equatable, Sendable {
    var lineIndex: Int
    var wordIndex: Int
    /// Accent shown while the word is lit, or the first color in a change.
    var accent: CodableColor
    /// Second solid color. Nil when the word only blinks.
    var alternate: CodableColor?
    /// When true the word blinks between the established text color and `accent`.
    var blinks: Bool
}
