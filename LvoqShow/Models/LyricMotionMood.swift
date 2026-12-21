//
//  LyricMotionMood.swift
//  LvoqShow
//

import Foundation

/// Energy the operator chooses for automatic art direction.
///
/// This is not a tempo reading. The document has no BPM field, and the director
/// must not invent one.
enum LyricMotionMood: String, Codable, Equatable, Sendable {
    case upbeat
    case slow

    var displayName: String {
        switch self {
        case .upbeat: AppLocalization.text("Upbeat")
        case .slow: AppLocalization.text("Slow")
        }
    }
}
