//
//  PresentationBackgroundPreference.swift
//  LvoqShow
//

import Foundation

/// Whether the preview follows slide cues or a user-picked background.
enum PresentationBackgroundPreference: Equatable, Sendable {
    /// No automatic slide cues; background only when the operator selects media.
    case none
    /// Song/slide cues apply only after explicit restore (not on every slide tap).
    case followSlideCue
    case manual(assetID: UUID)
}