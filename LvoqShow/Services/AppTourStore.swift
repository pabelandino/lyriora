//
//  AppTourStore.swift
//  LvoqShow
//

import Foundation

/// Remembers whether the first-run tour has already been finished or skipped.
enum AppTourStore {
    private static let completedKey = "lvoq.appTour.completed"

    static var hasCompleted: Bool {
        UserDefaults.standard.bool(forKey: completedKey)
    }

    static func markCompleted() {
        UserDefaults.standard.set(true, forKey: completedKey)
    }

    static func restart() {
        UserDefaults.standard.set(false, forKey: completedKey)
    }
}
