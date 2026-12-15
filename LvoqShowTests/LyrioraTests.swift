//
//  LyrioraTests.swift
//  LyrioraTests
//
//  Created by Pabel Andino on 8/3/26.
//

import Foundation
import Testing
@testable import LvoqShow

struct LvoqShowTests {

    @Test func bibleVersionNameKeepsKingJamesTitleCase() {
        #expect(BibleVersionDisplayFormatter.prettyName(from: "King James Version") == "King James Version")
        #expect(BibleVersionDisplayFormatter.prettyName(from: "Reina Valera 1909") == "Reina Valera 1909")
        #expect(BibleVersionDisplayFormatter.prettyName(from: "KJV") == "KJV")
    }

    @Test func bundledBiblesParseOpeningVerse() throws {
        let expected = [
            "en": "In the beginning",
            "es": "principio",
            "pt": "princípio"
        ]

        for edition in BundledBibleCatalog.editions {
            let url = try #require(edition.bundleURL)
            let index = try BibleXMLParser.parse(data: Data(contentsOf: url))
            let text = try #require(
                index.book(1)?.chapter(1)?.verses.first { $0.number == 1 }?.text
            )
            let fragment = try #require(expected[edition.languageCode])
            #expect(text.localizedCaseInsensitiveContains(fragment))
        }
    }

    @Test func bibleSearchParsesBookChapterAndVerse() {
        let juan = BibleSearchEngine.parseReference("Juan 3:16")
        #expect(juan?.bookNumber == 43)
        #expect(juan?.chapter == 3)
        #expect(juan?.verse == 16)

        let compact = BibleSearchEngine.parseReference("Juan3,16")
        #expect(compact?.bookNumber == 43)
        #expect(compact?.chapter == 3)
        #expect(compact?.verse == 16)

        let sanJuan = BibleSearchEngine.parseReference("San Juan 3")
        #expect(sanJuan?.bookNumber == 43)
        #expect(sanJuan?.chapter == 3)
        #expect(sanJuan?.verse == nil)

        let abbreviated = BibleSearchEngine.parseReference("Jn. 3.16")
        #expect(abbreviated?.bookNumber == 43)
        #expect(abbreviated?.verse == 16)
    }

    @Test func interfaceCopyFollowsSelectedLanguage() {
        let previous = AppLocalization.preferredLanguageCode
        defer { AppLocalization.apply(preferredLanguageCode: previous) }

        AppLocalization.apply(preferredLanguageCode: "es")
        #expect(L10n.Settings.languageSection == "Idioma")
        #expect(Bundle.main.localizedString(forKey: "Done", value: nil, table: "Localizable") == "Listo")
        #expect(String(localized: "Done", table: "Localizable") == "Listo")

        AppLocalization.apply(preferredLanguageCode: "pt")
        #expect(Bundle.main.localizedString(forKey: "Done", value: nil, table: "Localizable") == "Concluído")

        AppLocalization.apply(preferredLanguageCode: nil)
        #expect(Bundle.main.localizedString(forKey: "Done", value: nil, table: "Localizable") == "Done")
    }

    @Test func bibleReferenceFollowsAppLanguage() {
        let book = BibleBookCatalog.book(number: 43)
        let previous = AppLocalization.preferredLanguageCode
        defer { AppLocalization.apply(preferredLanguageCode: previous) }

        AppLocalization.apply(preferredLanguageCode: "en")
        #expect(book?.formattedReference(chapter: 3, verse: 16) == "John 3:16")

        AppLocalization.apply(preferredLanguageCode: "es")
        #expect(book?.formattedReference(chapter: 3, verse: 16) == "Juan 3:16")

        AppLocalization.apply(preferredLanguageCode: "pt")
        #expect(book?.formattedReference(chapter: 3, verse: 16) == "João 3:16")
    }

    @Test func parseSections_respectsUnicodeLineSeparatorsFromWebClipboard() {
        let lineBreak = "\u{2028}"
        let raw = """
        Verso
        Has cambiado mi lamento en baile\(lineBreak)Me ceñiste todo de alegría
        """

        let result = LyricImportParser.parseSections(raw)

        #expect(result.sections.count == 1)
        #expect(result.sections[0].lines.count == 2)
        #expect(result.sections[0].lines[0] == "Has cambiado mi lamento en baile")
        #expect(result.sections[0].lines[1] == "Me ceñiste todo de alegría")
    }

    @Test func makeSlides_joinsParsedLinesWithStandardNewlines() {
        let lineBreak = "\u{2028}"
        let raw = """
        Verso
        Primera línea\(lineBreak)Segunda línea
        """

        let parsed = LyricImportParser.parse(raw)
        #expect(parsed.slides.count == 1)
        #expect(parsed.slides[0].text == "Primera línea\nSegunda línea")
    }

}
