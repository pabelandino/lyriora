//
//  L10n.swift
//  Lyriora
//

import Foundation

/// Type-safe access to `Localizable.xcstrings`. Keep keys grouped by feature; add
/// new strings to the catalog before referencing them here.
enum L10n {
    private static let table = "Localizable"

    enum App {
        /// Marketing name shown in UI copy (localized where appropriate).
        static var displayName: String {
            String(localized: "app.display_name", table: table)
        }
    }

    enum Main {
        static var rotateIPhoneTitle: String {
            String(localized: "main.rotate_iphone.title", table: table)
        }

        static var rotateIPhoneBody: String {
            String(localized: "main.rotate_iphone.body", table: table)
        }
    }

    enum Settings {
        static var languageSection: String {
            String(localized: "settings.language.section", table: table)
        }

        static var languageSystem: String {
            String(localized: "settings.language.system", table: table)
        }

        static var languageFooter: String {
            String(localized: "settings.language.footer", table: table)
        }

        static func languageName(for locale: AppLocale) -> String {
            locale.localizedName
        }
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
            String(localized: key, table: table, locale: AppLocalization.resolvedLocale)
        }
    }

    enum ArtDirection {
        static var moodTitle: String { string("artDirection.mood.title") }
        static var moodMessage: String { string("artDirection.mood.message") }
        static var joyful: String { string("artDirection.mood.joyful") }
        static var reflective: String { string("artDirection.mood.reflective") }
        static var cancel: String { string("artDirection.mood.cancel") }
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
            String(localized: key, table: table, locale: AppLocalization.resolvedLocale)
        }
    }
}