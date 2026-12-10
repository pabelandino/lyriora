//
//  ProPresenterPresentationParserTests.swift
//  LyrioraTests
//

import Foundation
import Testing
@testable import LvoqShow

struct ProPresenterPresentationParserTests {
    private func fixtureURL(_ name: String) -> URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .appendingPathComponent("Fixtures/ProPresenter/\(name)", isDirectory: false)
    }

    @Test func preShow_importsVideoOnlyPresentation() throws {
        let data = try Data(contentsOf: fixtureURL("PRE-SHOW.pro"))
        let parsed = ProPresenterPresentationParser.parsePresentation(fromPresentationData: data)
        #expect(parsed.hasImportableContent)
        #expect(parsed.lyricSlides.count == 1)
        #expect(parsed.lyricSlides[0].proPresenterLabel == "Lower 3rd Shape")
        let refs = ProPresenterPresentationParser.referencedMediaFileNames(inPresentationData: data)
        #expect(refs.contains { $0.localizedCaseInsensitiveContains("QR_ADORACION") })
    }

    @Test func bienvenido_parsesProPresenterSlideLabelsAndCOALOReference() throws {
        let data = try Data(contentsOf: fixtureURL("BIENVENIDO_AQUI.pro"))
        let parsed = ProPresenterPresentationParser.parsePresentation(fromPresentationData: data)
        #expect(parsed.lyricSlides.first?.proPresenterLabel == "En blanco")
        let labels = parsed.lyricSlides.map(\.proPresenterLabel)
        #expect(labels.contains("Lower 3rd Shape"))
        let refs = ProPresenterPresentationParser.referencedMediaFileNames(inPresentationData: data)
        #expect(refs.contains { $0.localizedCaseInsensitiveContains("COALO") && $0.localizedCaseInsensitiveContains("OPENER") })
    }

    @Test func mediaStemMatches_COALOArchiveSuffix() {
        #expect(
            ProPresenterMediaLinking.mediaStemMatchesReference(
                "coalopener",
                catalogStem: "coalopener1"
            )
        )
    }
}