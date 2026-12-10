//
//  SlideTextFrame.swift
//  LvoqShow
//

import Foundation

/// Resting placement of a slide's text block on the canvas.
///
/// Animation effects move glyphs inside this frame. They do not change it.
struct SlideTextFrame: Codable, Equatable, Sendable {
    /// Normalized center on the canvas. Ignored until `isCustomPlacement` is true.
    var centerX: Double
    var centerY: Double
    /// Fraction of the canvas width used as a fixed wrap width. Nil hugs the text.
    var widthRatio: Double?
    var isCustomPlacement: Bool

    nonisolated static let minimumWidthRatio = 0.12
    nonisolated static let maximumWidthRatio = 0.96

    nonisolated static let automatic = SlideTextFrame(
        centerX: 0.5,
        centerY: 0.5,
        widthRatio: nil,
        isCustomPlacement: false
    )

    init(
        centerX: Double = 0.5,
        centerY: Double = 0.5,
        widthRatio: Double? = nil,
        isCustomPlacement: Bool = false
    ) {
        self.centerX = centerX
        self.centerY = centerY
        self.widthRatio = widthRatio.map(Self.clampedWidthRatio)
        self.isCustomPlacement = isCustomPlacement
    }

    private enum CodingKeys: String, CodingKey {
        case centerX
        case centerY
        case widthRatio
        case isCustomPlacement
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        centerX = try container.decodeIfPresent(Double.self, forKey: .centerX) ?? 0.5
        centerY = try container.decodeIfPresent(Double.self, forKey: .centerY) ?? 0.5
        if let ratio = try container.decodeIfPresent(Double.self, forKey: .widthRatio) {
            widthRatio = Self.clampedWidthRatio(ratio)
        } else {
            widthRatio = nil
        }
        isCustomPlacement = try container.decodeIfPresent(Bool.self, forKey: .isCustomPlacement) ?? false
    }

    nonisolated static func clampedWidthRatio(_ ratio: Double) -> Double {
        min(max(ratio, minimumWidthRatio), maximumWidthRatio)
    }
}
