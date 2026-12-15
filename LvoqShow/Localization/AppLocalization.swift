//
//  AppLocalization.swift
//  Lyriora
//

import Foundation
import ObjectiveC
import SwiftUI

/// In-app language override. When `preferredLanguageCode` is `nil`, the app follows the system.
enum AppLocalization {
    private(set) static var preferredLanguageCode: String?
    /// Language bundle used for lookups. Read from the bundle swizzle, which is not on the main actor.
    nonisolated(unsafe) fileprivate static var languageBundle: Bundle?
    private static var didSwizzleBundle = false

    static func apply(preferredLanguageCode code: String?) {
        let normalized: String?
        if let code, AppLocale(rawValue: code) != nil {
            normalized = code
        } else {
            normalized = nil
        }
        preferredLanguageCode = normalized
        languageBundle = normalized.flatMap(bundle(forLanguageCode:))
        installBundleOverrideIfNeeded()
    }

    static var resolvedLocale: Locale {
        guard let code = preferredLanguageCode else {
            return .autoupdatingCurrent
        }
        return Locale(identifier: code)
    }

    /// Looks up `Localizable.xcstrings` in the in-app language, including the system language.
    static func text(_ key: String.LocalizationValue) -> String {
        if let languageBundle {
            return String(localized: key, table: "Localizable", bundle: languageBundle)
        }
        return String(localized: key, table: "Localizable", locale: resolvedLocale)
    }

    static func format(_ key: String.LocalizationValue, _ args: CVarArg...) -> String {
        String(format: text(key), locale: resolvedLocale, arguments: args)
    }

    /// Use with `.environment(\.locale, …)` only when overriding; omit the modifier for system default.
    static var environmentLocale: Locale? {
        guard let code = preferredLanguageCode else { return nil }
        return Locale(identifier: code)
    }

    private static func bundle(forLanguageCode code: String) -> Bundle? {
        guard let path = Bundle.main.path(forResource: code, ofType: "lproj") else { return nil }
        return Bundle(path: path)
    }

    /// `Text("…")` resolves through `Bundle.localizedString`. Point that lookup at the selected language.
    private static func installBundleOverrideIfNeeded() {
        guard !didSwizzleBundle else { return }
        didSwizzleBundle = true
        guard
            let original = class_getInstanceMethod(
                Bundle.self,
                #selector(Bundle.localizedString(forKey:value:table:))
            ),
            let swizzled = class_getInstanceMethod(
                Bundle.self,
                #selector(Bundle.app_localizedString(forKey:value:table:))
            )
        else {
            return
        }
        method_exchangeImplementations(original, swizzled)
    }
}

extension Bundle {
    @objc nonisolated func app_localizedString(
        forKey key: String,
        value: String?,
        table tableName: String?
    ) -> String {
        if self === Bundle.main, let override = AppLocalization.languageBundle {
            return override.app_localizedString(forKey: key, value: value, table: tableName)
        }
        return app_localizedString(forKey: key, value: value, table: tableName)
    }
}

private struct AppLocaleEnvironmentModifier: ViewModifier {
    let languageCode: String?

    func body(content: Content) -> some View {
        if let code = languageCode, AppLocale(rawValue: code) != nil {
            content.environment(\.locale, Locale(identifier: code))
        } else {
            content
        }
    }
}

extension View {
    func appLocaleEnvironment(languageCode: String?) -> some View {
        modifier(AppLocaleEnvironmentModifier(languageCode: languageCode))
    }

    /// Rebuilds localized labels after the in-app language changes.
    func refreshOnLanguageChange(_ revision: Int) -> some View {
        id(revision)
    }
}
