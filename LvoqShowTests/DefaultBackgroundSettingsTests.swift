//
//  DefaultBackgroundSettingsTests.swift
//  LvoqShowTests
//

import Foundation
import Testing
@testable import LvoqShow

struct DefaultBackgroundSettingsTests {
    @Test func bundledPhotoShowsCreditUntilALibraryImageIsChosen() {
        var settings = DefaultBackgroundSettings.default
        #expect(settings.showsPhotoCredit)
        #expect(settings.usesBundledPhoto)

        let asset = MediaAsset(kind: .image, fileName: "stage.jpg")
        settings.useLibraryImage(asset)
        #expect(!settings.usesBundledPhoto)
        #expect(settings.customImageAssetID == asset.id)

        settings.useBundledPhoto()
        #expect(settings.showsPhotoCredit)
        #expect(settings.customImageAssetID == nil)
    }

    @Test func legacyDefaultBlurMigratesToTheNewPhotoLook() throws {
        let json = """
        {
          "preset": "meshWaves",
          "blurRadius": 72,
          "overlayOpacity": 0.32
        }
        """.data(using: .utf8)!
        let decoded = try JSONDecoder().decode(DefaultBackgroundSettings.self, from: json)
        #expect(decoded.usesBundledPhoto)
        #expect(decoded.blurRadius == DefaultBackgroundSettings.default.blurRadius)
        #expect(decoded.overlayOpacity == DefaultBackgroundSettings.default.overlayOpacity)
        #expect(decoded.showsPhotoCredit)
    }

    @Test func previousPhotoOverlayMigratesToTheDarkerDefault() throws {
        let json = """
        {
          "preset": "meshWaves",
          "blurRadius": 0,
          "overlayOpacity": 0.10
        }
        """.data(using: .utf8)!
        let decoded = try JSONDecoder().decode(DefaultBackgroundSettings.self, from: json)
        #expect(decoded.overlayOpacity == DefaultBackgroundSettings.default.overlayOpacity)
    }

    @Test func bundledPhotoPageURLPointsAtThePexelsPhoto() {
        #expect(
            DefaultBackgroundSettings.bundledPhotoPageURL?.absoluteString
                == "https://www.pexels.com/photo/blurry-image-of-a-brownish-background-1242348/"
        )
    }
}
