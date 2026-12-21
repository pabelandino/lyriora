//
//  L10n.swift
//  Lyriora
//

import Foundation

/// Type-safe access to `Localizable.xcstrings`. Keep keys grouped by feature; add
/// new strings to the catalog before referencing them here.
enum L10n {
    enum App {
        /// Marketing name shown in UI copy (localized where appropriate).
        static var displayName: String {
            AppLocalization.text("app.display_name")
        }
    }

    enum Main {
        static var rotateIPhoneTitle: String {
            AppLocalization.text("main.rotate_iphone.title")
        }

        static var rotateIPhoneBody: String {
            AppLocalization.text("main.rotate_iphone.body")
        }
    }

    enum Settings {
        static var languageSection: String { AppLocalization.text("settings.language.section") }
        static var languageSystem: String { AppLocalization.text("settings.language.system") }
        static var languageFooter: String { AppLocalization.text("settings.language.footer") }

        static func languageName(for locale: AppLocale) -> String {
            locale.localizedName
        }

        static var bibleCitationSection: String { string("settings.bibleCitation.section") }
        static var bibleCitationToggle: String { string("settings.bibleCitation.toggle") }
        static var bibleCitationFooter: String { string("settings.bibleCitation.footer") }
        static var bibleCitationReset: String { string("settings.bibleCitation.reset") }
        static var bibleCitationDragHelp: String { string("settings.bibleCitation.dragHelp") }
        static var defaultBackgroundFooter: String { string("settings.defaultBackground.footer") }
        static var defaultBackgroundUsePhoto: String { string("settings.defaultBackground.usePhoto") }
        static var defaultBackgroundChooseLoaded: String { string("settings.defaultBackground.chooseLoaded") }
        static var defaultBackgroundImport: String { string("settings.defaultBackground.import") }
        static var defaultBackgroundEmpty: String { string("settings.defaultBackground.empty") }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum Background {
        static var photoCredit: String { AppLocalization.text("background.photoCredit") }
        static var photoCreditVisit: String { AppLocalization.text("background.photoCredit.visit") }
        static var photoCreditVisitHelp: String { AppLocalization.text("background.photoCredit.visitHelp") }
    }

    enum TextStyle {
        static var alignLeft: String { string("textStyle.align.left") }
        static var alignCenter: String { string("textStyle.align.center") }
        static var alignRight: String { string("textStyle.align.right") }
        static var alignTop: String { string("textStyle.align.top") }
        static var alignMiddle: String { string("textStyle.align.middle") }
        static var alignBottom: String { string("textStyle.align.bottom") }
        static var weightRegular: String { string("textStyle.weight.regular") }
        static var weightMedium: String { string("textStyle.weight.medium") }
        static var weightSemibold: String { string("textStyle.weight.semibold") }
        static var weightBold: String { string("textStyle.weight.bold") }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum ArtDirection {
        static var moodTitle: String { string("artDirection.mood.title") }
        static var moodMessage: String { string("artDirection.mood.message") }
        static var joyful: String { string("artDirection.mood.joyful") }
        static var reflective: String { string("artDirection.mood.reflective") }
        static var cancel: String { string("artDirection.mood.cancel") }
        static var wordColors: String { string("artDirection.wordColors") }
        static var wordColorsOn: String { string("artDirection.wordColors.on") }
        static var wordColorsOff: String { string("artDirection.wordColors.off") }
        static var inspectEmpty: String { string("artDirection.inspect.empty") }
        static var slideTypographyHint: String { string("artDirection.slide.typographyHint") }
        static var inspectHelp: String { string("artDirection.inspect.help") }
        static var generateHelp: String { string("artDirection.generate.help") }
        static var redesignSlideHelp: String { string("artDirection.slide.redesignHelp") }
        static var customStyleNote: String { string("artDirection.slide.customStyle") }

        static func slidePosition(current: Int, total: Int) -> String {
            String(
                format: string("artDirection.slide.position"),
                locale: AppLocalization.resolvedLocale,
                current,
                total
            )
        }

        static func redesignSlide(number: Int) -> String {
            String(
                format: string("artDirection.slide.redesign"),
                locale: AppLocalization.resolvedLocale,
                number
            )
        }

        static func recipeTitle(for recipeID: String) -> String {
            switch recipeID {
            case "poster": string("artDirection.recipe.poster")
            case "marquee": string("artDirection.recipe.marquee")
            case "overlap": string("artDirection.recipe.overlap")
            case "contrast": string("artDirection.recipe.contrast")
            case "breath": string("artDirection.recipe.breath")
            case "tilt": string("artDirection.recipe.tilt")
            case "chorus": string("artDirection.recipe.chorus")
            default: recipeID
            }
        }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum Common {
        static var cancel: String { string("common.cancel") }
        static var save: String { string("common.save") }
        static var ok: String { string("common.ok") }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum LyricEditor {
        static var editTitle: String { string("lyricEditor.editTitle") }
        static var newTitle: String { string("lyricEditor.newTitle") }
        static var saveHint: String { string("lyricEditor.saveHint") }
        static var lyrics: String { string("lyricEditor.nav.lyrics") }
        static var textStyle: String { string("lyricEditor.nav.textStyle") }
        static var styleSection: String { string("lyricEditor.style.section") }
        static var customStyle: String { string("lyricEditor.style.custom") }
        static var openTextStyle: String { string("lyricEditor.style.open") }
        static var title: String { string("lyricEditor.field.title") }
        static var titlePlaceholder: String { string("lyricEditor.field.titlePlaceholder") }
        static var artist: String { string("lyricEditor.field.artist") }
        static var artistPlaceholder: String { string("lyricEditor.field.artistPlaceholder") }
        static var pasteLyrics: String { string("lyricEditor.paste") }
        static var pasteHelp: String { string("lyricEditor.pasteHelp") }
        static var slides: String { string("lyricEditor.slides") }
        static var slidesEmpty: String { string("lyricEditor.slidesEmpty") }
        static var customSlide: String { string("lyricEditor.slide.custom") }
        static var emptySlide: String { string("lyricEditor.slide.empty") }
        static var revealSlideHelp: String { string("lyricEditor.slide.revealHelp") }
        static var source: String { string("lyricEditor.source") }
        static var sourcePlaceholder: String { string("lyricEditor.sourcePlaceholder") }
        static var updateSlides: String { string("lyricEditor.updateSlides") }
        static var importError: String { string("lyricEditor.importError") }

        static func sourceHelp(maxLines: Int) -> String {
            String(
                format: string("lyricEditor.source.help"),
                locale: AppLocalization.resolvedLocale,
                maxLines
            )
        }

        static func slideAccessibility(number: Int, section: String, excerpt: String) -> String {
            String(
                format: string("lyricEditor.slide.accessibility"),
                locale: AppLocalization.resolvedLocale,
                number,
                section,
                excerpt
            )
        }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum ThemePrompt {
        static var title: String { string("themePrompt.title") }
        static var save: String { string("themePrompt.save") }
        static var name: String { string("themePrompt.name") }
        static var namePlaceholder: String { string("themePrompt.namePlaceholder") }
        static var defaultName: String { string("themePrompt.defaultName") }
        static var lyricMessage: String { string("themePrompt.lyricMessage") }
        static var saveLyricOnly: String { string("themePrompt.saveLyricOnly") }
        static var exitMessage: String { string("themePrompt.exitMessage") }
        static var dontSave: String { string("themePrompt.dontSave") }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum AppTour {
        static var skip: String { string("appTour.skip") }
        static var next: String { string("appTour.next") }
        static var done: String { string("appTour.done") }
        static var settingsTitle: String { string("appTour.settings.title") }
        static var settingsAction: String { string("appTour.settings.action") }
        static var settingsFooter: String { string("appTour.settings.footer") }
        static var welcomeTitle: String { string("appTour.welcome.title") }
        static var welcomeBody: String { string("appTour.welcome.body") }
        static var welcomeHighlight: String { string("appTour.welcome.highlight") }
        static var mediaTitle: String { string("appTour.media.title") }
        static var mediaBody: String { string("appTour.media.body") }
        static var mediaHighlight: String { string("appTour.media.highlight") }
        static var lyricsTitle: String { string("appTour.lyrics.title") }
        static var lyricsBody: String { string("appTour.lyrics.body") }
        static var lyricsHighlight: String { string("appTour.lyrics.highlight") }
        static var slidesTitle: String { string("appTour.slides.title") }
        static var slidesBody: String { string("appTour.slides.body") }
        static var slidesHighlight: String { string("appTour.slides.highlight") }
        static var clearTitle: String { string("appTour.clear.title") }
        static var clearBody: String { string("appTour.clear.body") }
        static var clearHighlight: String { string("appTour.clear.highlight") }
        static var effectsTitle: String { string("appTour.effects.title") }
        static var effectsBody: String { string("appTour.effects.body") }
        static var effectsHighlight: String { string("appTour.effects.highlight") }
        static var bibleTitle: String { string("appTour.bible.title") }
        static var bibleBody: String { string("appTour.bible.body") }
        static var bibleHighlight: String { string("appTour.bible.highlight") }
        static var displayTitle: String { string("appTour.display.title") }
        static var displayBody: String { string("appTour.display.body") }
        static var displayHighlight: String { string("appTour.display.highlight") }

        static func progress(current: Int, total: Int) -> String {
            String(
                format: string("appTour.progress"),
                locale: AppLocalization.resolvedLocale,
                current,
                total
            )
        }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }

    enum Bible {
        static var importXML: String { string("bible.import.xml") }
        static var importPrompt: String { string("bible.import.prompt") }
        static var allLanguages: String { string("bible.language.all") }
        static var language: String { string("bible.language") }
        static var noVersionForLanguage: String { string("bible.language.empty") }
        static var emptyLibrary: String { string("bible.library.empty") }
        static var title: String { string("bible.title") }
        static var close: String { string("bible.close") }
        static var removeVersion: String { string("bible.removeVersion") }
        static var searchPlaceholder: String { string("bible.search.placeholder") }
        static var searchHint: String { string("bible.search.hint") }
        static var suggestions: String { string("bible.suggestions") }
        static var noMatches: String { string("bible.noMatches") }
        static var noMatchesDetail: String { string("bible.noMatches.detail") }
        static var goToPassage: String { string("bible.goToPassage") }
        static var book: String { string("bible.book") }
        static var chapter: String { string("bible.chapter") }
        static var verse: String { string("bible.verse") }
        static var textStyle: String { string("bible.textStyle") }
        static var selectVersion: String { string("bible.selectVersion") }
        static var wholeChapter: String { string("bible.wholeChapter") }

        static func verseCount(_ count: Int) -> String {
            String(
                format: string("bible.verseCount"),
                locale: AppLocalization.resolvedLocale,
                count
            )
        }

        static func present(_ reference: String) -> String {
            String(
                format: string("bible.present"),
                locale: AppLocalization.resolvedLocale,
                reference
            )
        }

        private static func string(_ key: String.LocalizationValue) -> String {
            AppLocalization.text(key)
        }
    }
}