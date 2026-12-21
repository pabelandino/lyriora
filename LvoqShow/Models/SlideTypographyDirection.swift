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
    /// When false, words keep the established text color.
    var wordColorsEnabled: Bool
    var wordColorCues: [WordColorCue]

    init(
        mood: LyricMotionMood,
        recipeID: String,
        recipeTitle: String,
        composition: TypographyComposition,
        blockRotationDegrees: Double,
        poses: [WordTypographyPose],
        lineTreatments: [LineTypographyTreatment],
        wordColorsEnabled: Bool = false,
        wordColorCues: [WordColorCue] = []
    ) {
        self.mood = mood
        self.recipeID = recipeID
        self.recipeTitle = recipeTitle
        self.composition = composition
        self.blockRotationDegrees = blockRotationDegrees
        self.poses = poses
        self.lineTreatments = lineTreatments
        self.wordColorsEnabled = wordColorsEnabled
        self.wordColorCues = wordColorCues
    }

    private enum CodingKeys: String, CodingKey {
        case mood, recipeID, recipeTitle, composition, blockRotationDegrees
        case poses, lineTreatments, wordColorsEnabled, wordColorCues
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        mood = try container.decode(LyricMotionMood.self, forKey: .mood)
        recipeID = try container.decode(String.self, forKey: .recipeID)
        recipeTitle = try container.decode(String.self, forKey: .recipeTitle)
        composition = try container.decode(TypographyComposition.self, forKey: .composition)
        blockRotationDegrees = try container.decode(Double.self, forKey: .blockRotationDegrees)
        poses = try container.decode([WordTypographyPose].self, forKey: .poses)
        lineTreatments = try container.decode([LineTypographyTreatment].self, forKey: .lineTreatments)
        wordColorsEnabled = try container.decodeIfPresent(Bool.self, forKey: .wordColorsEnabled) ?? false
        wordColorCues = try container.decodeIfPresent([WordColorCue].self, forKey: .wordColorCues) ?? []
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(mood, forKey: .mood)
        try container.encode(recipeID, forKey: .recipeID)
        try container.encode(recipeTitle, forKey: .recipeTitle)
        try container.encode(composition, forKey: .composition)
        try container.encode(blockRotationDegrees, forKey: .blockRotationDegrees)
        try container.encode(poses, forKey: .poses)
        try container.encode(lineTreatments, forKey: .lineTreatments)
        try container.encode(wordColorsEnabled, forKey: .wordColorsEnabled)
        try container.encode(wordColorCues, forKey: .wordColorCues)
    }

    func pose(line: Int, word: Int) -> WordTypographyPose? {
        poses.first { $0.lineIndex == line && $0.wordIndex == word }
    }

    func lineTreatment(line: Int) -> LineTypographyTreatment? {
        lineTreatments.first { $0.lineIndex == line }
    }

    func colorCue(line: Int, word: Int) -> WordColorCue? {
        wordColorCues.first { $0.lineIndex == line && $0.wordIndex == word }
    }
}
