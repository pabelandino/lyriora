//
//  PresentationState.swift
//  Lyriora
//

import Foundation

struct PresentationState: Equatable, Sendable {
    var showBackground: Bool
    var showLyrics: Bool
    var slideText: String?
    var lyricTitle: String?
    var background: PresentationBackground?
    var slideStyle: SlideTextStyle?
    var slideAnimationProfile: SlideAnimationProfile?
    var wordFontSizeOverrides: [WordFontSizeOverride] = []
    var typographyDirection: SlideTypographyDirection? = nil
    var slideID: UUID?
    var slidePresentationToken: Int = 0
    var videoLoops: Bool = true
    var isVideoPlaying: Bool = true
    var videoStopToken: Int = 0
    var bibleReferenceLabel: String?
    var bibleVersionName: String?
    var isBiblePresentation: Bool = false
    /// Library playback owns the video player. A cue from Lvoq Doc plays its own file.
    var usesLibraryVideoPlayer: Bool = true

    static let empty = PresentationState(
        showBackground: false,
        showLyrics: false,
        slideText: nil,
        lyricTitle: nil,
        background: nil,
        slideStyle: nil,
        videoLoops: true,
        isVideoPlaying: true
    )
}
