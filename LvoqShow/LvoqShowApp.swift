//
//  LvoqShowApp.swift
//  LvoqShow
//

import SwiftUI

@main
struct LvoqShowApp: App {
    @State private var viewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            MainView(viewModel: viewModel)
                #if os(macOS)
                .macHiddenTitleBarWindow()
                #endif
        }
        #if os(macOS)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 1440, height: 900)
        #endif

        #if os(macOS)
        WindowGroup(id: "lyric-editor", for: LyricEditorLaunch.self) { $launch in
            if let launch {
                LyricEditorView(
                    viewModel: viewModel,
                    existingLyricID: launch.existingLyricID
                )
                .appLocaleEnvironment(languageCode: viewModel.settings.uiLanguageCode)
                .macHiddenTitleBarWindow(allowsBackgroundDrag: false)
            }
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 1100, height: 780)
        #endif
    }
}