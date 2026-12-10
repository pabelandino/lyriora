//
//  AppTourStep.swift
//  LvoqShow
//

import Foundation

/// One stop in the first-run coach marks.
enum AppTourStep: Int, CaseIterable, Identifiable, Sendable {
    case welcome
    case media
    case lyrics
    case slides
    case clear
    case effects
    case bible
    case display

    var id: Int { rawValue }

    var anchor: AppTourAnchorID {
        switch self {
        case .welcome: .preview
        case .media: .media
        case .lyrics: .lyrics
        case .slides: .slides
        case .clear: .clear
        case .effects: .effects
        case .bible: .bible
        case .display: .display
        }
    }

    var symbolName: String {
        switch self {
        case .welcome: "sparkles"
        case .media: "photo.on.rectangle.angled"
        case .lyrics: "text.quote"
        case .slides: "rectangle.on.rectangle"
        case .clear: "xmark.circle"
        case .effects: "wand.and.stars"
        case .bible: "book"
        case .display: "display"
        }
    }

    var title: String {
        switch self {
        case .welcome: L10n.AppTour.welcomeTitle
        case .media: L10n.AppTour.mediaTitle
        case .lyrics: L10n.AppTour.lyricsTitle
        case .slides: L10n.AppTour.slidesTitle
        case .clear: L10n.AppTour.clearTitle
        case .effects: L10n.AppTour.effectsTitle
        case .bible: L10n.AppTour.bibleTitle
        case .display: L10n.AppTour.displayTitle
        }
    }

    var message: String {
        switch self {
        case .welcome: L10n.AppTour.welcomeBody
        case .media: L10n.AppTour.mediaBody
        case .lyrics: L10n.AppTour.lyricsBody
        case .slides: L10n.AppTour.slidesBody
        case .clear: L10n.AppTour.clearBody
        case .effects: L10n.AppTour.effectsBody
        case .bible: L10n.AppTour.bibleBody
        case .display: L10n.AppTour.displayBody
        }
    }

    /// Short label drawn as a tappable chip inside the card.
    var highlight: String {
        switch self {
        case .welcome: L10n.AppTour.welcomeHighlight
        case .media: L10n.AppTour.mediaHighlight
        case .lyrics: L10n.AppTour.lyricsHighlight
        case .slides: L10n.AppTour.slidesHighlight
        case .clear: L10n.AppTour.clearHighlight
        case .effects: L10n.AppTour.effectsHighlight
        case .bible: L10n.AppTour.bibleHighlight
        case .display: L10n.AppTour.displayHighlight
        }
    }

    var isLast: Bool {
        self == Self.allCases.last
    }
}

enum AppTourAnchorID: Hashable, Sendable {
    case preview
    case media
    case lyrics
    case slides
    case clear
    case effects
    case bible
    case display
}
