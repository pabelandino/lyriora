//
//  SlideTypographyDirection.swift
//  LvoqShow
//

import Foundation

/// Resting pose for one word. Entrance motion is a separate transition and settles into this pose.
struct WordTypographyPose: Codable, Equatable, Sendable {
    var lineIndex: Int
    var wordIndex: Int
    var fontScale: Double
    var rotationDegrees: Double
    var offsetX: Double
    var offsetY: Double
    var tracking: Double
    var fontFamily: PresentationFontFamily?
    var fontWeight: PresentationFontWeight?
}

/// How the generated words occupy the slide.
enum TypographyComposition: String, Codable, Equatable, Sendable {
    /// Source lines, with a strong size difference between words.
    case flow
    /// Each word is its own row and fills the width, like a poster.
    case poster
    /// One huge line that spans the slide.
    case marquee
    /// Words collide, and one of them rests at a sharp angle.
    case overlap
    /// One or two words are much larger than the rest.
    case contrast
}

/// Optional per-line alignment and a small resting tilt.
struct LineTypographyTreatment: Codable, Equatable, Sendable {
    var lineIndex: Int
    var alignment: PresentationTextHorizontalAlignment
    var rotationDegrees: Double
}

/// Generated art direction for one slide. Resolved before the slide is shown.
struct SlideTypographyDirection: Codable, Equatable, Sendable {
    var mood: LyricMotionMood
    var recipeID: String
    var recipeTitle: String
    var composition: TypographyComposition
    var blockRotationDegrees: Double
    var poses: [WordTypographyPose]
    var lineTreatments: [LineTypographyTreatment]

    func pose(line: Int, word: Int) -> WordTypographyPose? {
        poses.first { $0.lineIndex == line && $0.wordIndex == word }
    }

    func lineTreatment(line: Int) -> LineTypographyTreatment? {
        lineTreatments.first { $0.lineIndex == line }
    }
}
