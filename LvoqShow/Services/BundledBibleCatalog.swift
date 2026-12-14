//
//  BundledBibleCatalog.swift
//  Lyriora
//

import Foundation

/// Public-domain Bibles shipped with the app.
/// English King James, Spanish Reina-Valera 1909, and Portuguese Almeida 1753.
enum BundledBibleCatalog {
    struct Edition: Sendable, Identifiable {
        let id: UUID
        let resourceName: String
        let languageCode: String
        let displayName: String
        let translation: String

        var bundleURL: URL? {
            let subdirectories: [String?] = ["BundledBibles", "Resources/BundledBibles", nil]
            for subdirectory in subdirectories {
                if let url = Bundle.main.url(
                    forResource: resourceName,
                    withExtension: "xml",
                    subdirectory: subdirectory
                ) {
                    return url
                }
            }
            return nil
        }

        func makeManifest(fileName: String) -> BibleVersionManifest {
            BibleVersionManifest(
                id: id,
                displayName: displayName,
                translation: translation,
                fileName: fileName,
                languageCode: languageCode
            )
        }
    }

    static let editions: [Edition] = [
        Edition(
            id: UUID(uuidString: "4B1B1E00-0000-4000-8000-0000000000E1")!,
            resourceName: "EnglishKJBible",
            languageCode: "en",
            displayName: "King James Version",
            translation: "English KJV"
        ),
        Edition(
            id: UUID(uuidString: "4B1B1E00-0000-4000-8000-0000000000E2")!,
            resourceName: "SpanishRVR1909Bible",
            languageCode: "es",
            displayName: "Reina Valera 1909",
            translation: "Spanish RVR 1909"
        ),
        Edition(
            id: UUID(uuidString: "4B1B1E00-0000-4000-8000-0000000000E3")!,
            resourceName: "PortugueseAlmeida1753Bible",
            languageCode: "pt",
            displayName: "Almeida 1753",
            translation: "Portuguese Almeida 1753"
        )
    ]

    static var preferredLanguageCode: String {
        if let code = AppLocalization.preferredLanguageCode, AppLocale(rawValue: code) != nil {
            return code
        }
        let systemCode = Locale.autoupdatingCurrent.language.languageCode?.identifier
        if let systemCode, AppLocale(rawValue: systemCode) != nil {
            return systemCode
        }
        return AppLocale.english.languageCode
    }

    static func inferLanguageCode(displayName: String, translation: String) -> String? {
        let blob = (displayName + " " + translation)
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "en"))
            .lowercased()

        if blob.contains("portuguese") || blob.contains("portugues") || blob.contains("almeida") {
            return "pt"
        }
        if blob.contains("spanish") || blob.contains("espanol") || blob.contains("reina") || blob.contains("valera") {
            return "es"
        }
        if blob.contains("english") || blob.contains("king james") || blob.contains("kjv") {
            return "en"
        }
        return nil
    }
}
