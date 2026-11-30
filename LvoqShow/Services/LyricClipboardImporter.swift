//
//  LyricClipboardImporter.swift
//  Lyriora
//

import Foundation

#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

enum LyricClipboardImporter {
    static func readImportPayload() throws -> (text: String, rtfData: Data?) {
        #if canImport(UIKit)
        let pasteboard = UIPasteboard.general
        if let rtf = pasteboard.data(forPasteboardType: "public.rtf"), !rtf.isEmpty {
            let text = pasteboard.string ?? ""
            return (text, rtf)
        }
        guard let text = pasteboard.string else {
            throw LyricImportError.notText
        }
        return (text, nil)
        #elseif os(macOS)
        let pasteboard = NSPasteboard.general
        if let rtf = pasteboard.data(forType: .rtf), !rtf.isEmpty {
            let text = pasteboard.string(forType: .string) ?? ""
            return (LyricImportParser.normalizedLineBreaks(text), rtf)
        }
        guard let text = pasteboard.string(forType: .string) else {
            throw LyricImportError.notText
        }
        return (LyricImportParser.normalizedLineBreaks(text), nil)
        #else
        throw LyricImportError.notText
        #endif
    }

    static func readText() throws -> String {
        let payload = try readImportPayload()
        guard payload.rtfData != nil || LyricImportParser.isLikelyText(payload.text) else {
            throw LyricImportError.unsupportedContent
        }
        return payload.text
    }
}