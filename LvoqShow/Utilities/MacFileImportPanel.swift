//
//  MacFileImportPanel.swift
//  Lyriora
//

#if os(macOS)
import AppKit
import UniformTypeIdentifiers

enum MacFileImportPanel {
    @MainActor
    static func pickFiles(
        contentTypes: [UTType],
        allowsMultipleSelection: Bool,
        title: String = "Choose Files",
        message: String = "Select media to copy into Lvoq Show.",
        allowsOtherFileTypes: Bool = false
    ) -> [URL] {
        let panel = NSOpenPanel()
        panel.title = title
        panel.message = message
        panel.allowedContentTypes = contentTypes
        panel.allowsMultipleSelection = allowsMultipleSelection
        panel.allowsOtherFileTypes = allowsOtherFileTypes
        panel.canChooseFiles = true
        panel.canChooseDirectories = false
        panel.canCreateDirectories = false
        panel.isExtensionHidden = false
        panel.treatsFilePackagesAsDirectories = false
        guard panel.runModal() == .OK else { return [] }
        return panel.urls
    }

    @MainActor
    static func pickBibleXML() -> URL? {
        pickFiles(
            contentTypes: [.xml, .plainText, .text],
            allowsMultipleSelection: false,
            title: L10n.Bible.importXML,
            message: L10n.Bible.importPrompt,
            allowsOtherFileTypes: true
        ).first
    }
}
#endif
