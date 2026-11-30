//
//  RTFLyricBridge.swift
//  Lyriora
//

import Foundation
import SwiftUI

#if canImport(AppKit)
import AppKit
#endif

struct RichTextSlide: Sendable, Equatable {
    var text: String
    var style: SlideTextStyle
    var wordFontSizeOverrides: [WordFontSizeOverride]
    /// ProPresenter `Media/Assets/...` reference for this lyrics slide's background cue.
    var proPresenterBackgroundMediaFileName: String?
    /// Slide row label from the `.pro` cue timeline (e.g. "Lower 3rd Shape", "En blanco").
    var proPresenterLabel: String?
}

enum RTFLyricBridge {
    static func slide(fromRTFData data: Data) -> RichTextSlide? {
        #if canImport(AppKit)
        guard let attributed = try? NSAttributedString(
            data: data,
            options: [.documentType: NSAttributedString.DocumentType.rtf],
            documentAttributes: nil
        ) else {
            return nil
        }
        let text = attributed.string.trimmingCharacters(in: .whitespacesAndNewlines)
        return text.isEmpty ? nil : slideChunk(from: attributed)
        #else
        return nil
        #endif
    }

    static func slides(fromRTFData data: Data) -> [RichTextSlide] {
        #if canImport(AppKit)
        guard let attributed = try? NSAttributedString(
            data: data,
            options: [.documentType: NSAttributedString.DocumentType.rtf],
            documentAttributes: nil
        ) else {
            return []
        }

        let plain = attributed.string.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !plain.isEmpty else { return [] }

        let paragraphs = plain
            .components(separatedBy: "\n")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        if paragraphs.count <= 1 {
            return [slideChunk(from: attributed)]
        }

        return paragraphs.map { line in
            let range = (attributed.string as NSString).range(of: line)
            guard range.location != NSNotFound else {
                return RichTextSlide(
                    text: line,
                    style: style(from: attributed, range: NSRange(location: 0, length: min(attributed.length, 1))),
                    wordFontSizeOverrides: []
                )
            }
            let substring = attributed.attributedSubstring(from: range)
            return slideChunk(from: substring)
        }
        #else
        return []
        #endif
    }

    static func importResult(fromRTFData data: Data, styleProfile: LyricStyleProfile = .default) -> LyricImportResult {
        let richSlides = slides(fromRTFData: data)
        guard !richSlides.isEmpty else {
            return LyricImportResult(
                title: nil,
                sections: [],
                slides: [],
                language: .unknown,
                warnings: ["No text found in RTF content."]
            )
        }

        let lyricSlides: [LyricSlide] = richSlides.enumerated().map { index, chunk in
            LyricSlide(
                order: index,
                text: chunk.text,
                tag: .unknown,
                style: chunk.style,
                wordFontSizeOverrides: chunk.wordFontSizeOverrides
            )
        }

        let sections = LyricImportParser.sections(from: lyricSlides)
        let body = richSlides.map(\.text).joined(separator: "\n\n")
        let sectionResult = LyricImportParser.parseSections(body)

        return LyricImportResult(
            title: sectionResult.title,
            sections: sections.isEmpty ? sectionResult.sections : sections,
            slides: lyricSlides,
            language: sectionResult.language,
            warnings: []
        )
    }

    #if canImport(AppKit)
    static func slideChunk(from attributed: NSAttributedString) -> RichTextSlide {
        let text = attributed.string.trimmingCharacters(in: .whitespacesAndNewlines)
        let styleRange = NSRange(location: 0, length: max(attributed.length, 1))
        let style = style(from: attributed, range: styleRange)
        let overrides = wordOverrides(from: attributed)
        return RichTextSlide(text: text, style: style, wordFontSizeOverrides: overrides)
    }

    static func style(from attributed: NSAttributedString, range: NSRange) -> SlideTextStyle {
        var resolved = SlideTextStyle.default
        let clamped = NSIntersectionRange(range, NSRange(location: 0, length: attributed.length))
        guard clamped.length > 0 else { return resolved }

        var dominantSize: CGFloat = 0
        var dominantFont: NSFont?
        var checked = 0

        attributed.enumerateAttribute(.font, in: clamped) { value, _, _ in
            checked += 1
            guard let font = value as? NSFont else { return }
            if font.pointSize >= dominantSize {
                dominantSize = font.pointSize
                dominantFont = font
            }
        }

        if let dominantFont {
            resolved.fontFamily = mapFontFamily(dominantFont)
            resolved.fontWeight = mapWeight(dominantFont)
            resolved.maxFontSize = Double(dominantSize)
            resolved.minFontSize = Double(dominantSize)
            resolved.isAdaptiveScalingEnabled = false
        }

        if let color = attributed.attribute(.foregroundColor, at: clamped.location, effectiveRange: nil) as? NSColor {
            resolved.textColor = CodableColor(from: Color(nsColor: color))
        }

        if let paragraph = attributed.attribute(.paragraphStyle, at: clamped.location, effectiveRange: nil) as? NSParagraphStyle {
            resolved.horizontalAlignment = PresentationTextHorizontalAlignment.from(nsAlignment: paragraph.alignment)
        }

        return resolved
    }

    static func applyProPresenterLayoutHeuristics(to style: inout SlideTextStyle, hasBackgroundMediaCue: Bool) {
        if hasBackgroundMediaCue {
            style.verticalAlignment = .top
        }
    }

    static func applyLayoutOverrides(from slideText: String, to style: inout SlideTextStyle) {
        let overrides = SlideTextMarkup.layoutOverrides(from: slideText)
        if let horizontal = overrides.horizontal {
            style.horizontalAlignment = horizontal
        }
        if let vertical = overrides.vertical {
            style.verticalAlignment = vertical
        }
    }

    private static func wordOverrides(from attributed: NSAttributedString) -> [WordFontSizeOverride] {
        let plain = attributed.string
        let lines = plain.components(separatedBy: "\n")
        var overrides: [WordFontSizeOverride] = []
        var searchStart = plain.startIndex

        for (lineIndex, line) in lines.enumerated() {
            let words = line.split(whereSeparator: \.isWhitespace)
            for (wordIndex, word) in words.enumerated() {
                guard let wordRange = plain.range(
                    of: String(word),
                    range: searchStart..<plain.endIndex
                ) else { continue }

                let nsRange = NSRange(wordRange, in: plain)
                guard let font = attributed.attribute(.font, at: nsRange.location, effectiveRange: nil) as? NSFont else {
                    searchStart = wordRange.upperBound
                    continue
                }

                overrides.append(
                    WordFontSizeOverride(
                        line: lineIndex,
                        word: wordIndex,
                        fontSize: Double(font.pointSize)
                    )
                )
                searchStart = wordRange.upperBound
            }
            if let newline = plain[searchStart...].firstIndex(of: "\n") {
                searchStart = plain.index(after: newline)
            }
        }

        return overrides
    }

    private static func mapFontFamily(_ font: NSFont) -> PresentationFontFamily {
        let name = font.fontName.lowercased()
        if name.contains("arial") { return .arial }
        if name.contains("avenir") { return .avenirNext }
        if name.contains("helvetica") { return .helveticaNeue }
        if name.contains("georgia") { return .georgia }
        if name.contains("futura") { return .futura }
        if name.contains("courier") { return .courierNew }
        if name.contains("times") { return .timesNewRoman }
        if name.contains("palatino") { return .palatino }
        if name.contains("gill") { return .gillSans }
        if name.contains("baskerville") { return .baskerville }
        if name.contains("trebuchet") { return .trebuchetMS }
        if name.contains("typewriter") { return .americanTypewriter }
        if name.contains("didot") { return .didot }
        return .systemDefault
    }

    private static func mapWeight(_ font: NSFont) -> PresentationFontWeight {
        if font.fontDescriptor.symbolicTraits.contains(.bold) {
            return .bold
        }
        let weight = font.fontDescriptor.object(forKey: .traits) as? [NSFontDescriptor.TraitKey: Any]
        let raw = (weight?[.weight] as? CGFloat) ?? 0
        if raw >= 0.55 { return .semibold }
        if raw >= 0.3 { return .medium }
        return .regular
    }
    #endif
}