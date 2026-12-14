//
//  BibleXMLParser.swift
//  Lyriora
//

import Foundation

enum BibleXMLParserError: LocalizedError {
    case invalidFormat
    case parseFailed(String)

    var errorDescription: String? {
        switch self {
        case .invalidFormat:
            "The file is not a valid Beblia Bible XML document."
        case .parseFailed(let detail):
            "Failed to parse Bible XML: \(detail)"
        }
    }
}

enum BibleXMLParser {
    static func parse(data: Data) throws -> BibleVersionIndex {
        let delegate = ParserDelegate()
        let parser = XMLParser(data: data)
        parser.delegate = delegate

        guard parser.parse() else {
            if let error = parser.parserError {
                throw BibleXMLParserError.parseFailed(error.localizedDescription)
            }
            throw BibleXMLParserError.invalidFormat
        }

        guard !delegate.books.isEmpty else {
            throw BibleXMLParserError.invalidFormat
        }

        return BibleVersionIndex(
            translation: delegate.translation,
            link: delegate.link,
            status: delegate.status,
            books: delegate.books.sorted { $0.number < $1.number }
        )
    }
}

private final class ParserDelegate: NSObject, XMLParserDelegate, @unchecked Sendable {
    nonisolated(unsafe) var translation = ""
    nonisolated(unsafe) var link: String?
    nonisolated(unsafe) var status: String?
    nonisolated(unsafe) private(set) var books: [BibleBookIndex] = []

    nonisolated(unsafe) private var currentBookNumber: Int?
    nonisolated(unsafe) private var currentChapters: [BibleChapterIndex] = []
    nonisolated(unsafe) private var currentChapterNumber: Int?
    nonisolated(unsafe) private var currentVerses: [BibleVerseIndex] = []
    nonisolated(unsafe) private var currentVerseNumber: Int?
    nonisolated(unsafe) private var currentVerseText = ""

    nonisolated func parser(
        _ parser: XMLParser,
        didStartElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?,
        attributes attributeDict: [String: String] = [:]
    ) {
        switch elementName.lowercased() {
        case "bible", "xmlbible":
            translation = stringAttribute(attributeDict, keys: ["translation", "biblename", "name"]) ?? "Bible"
            link = stringAttribute(attributeDict, keys: ["link"])
            status = stringAttribute(attributeDict, keys: ["status"])
        case "book", "b", "biblebook":
            flushChapter()
            flushBook()
            currentBookNumber = bookNumber(in: attributeDict)
            currentChapters = []
        case "chapter", "c":
            flushChapter()
            currentChapterNumber = intAttribute(attributeDict, keys: ["number", "n", "cnumber", "id"])
            currentVerses = []
        case "verse", "v", "vers":
            currentVerseNumber = intAttribute(attributeDict, keys: ["number", "n", "vnumber", "id"])
            currentVerseText = ""
        default:
            break
        }
    }

    nonisolated func parser(_ parser: XMLParser, foundCharacters string: String) {
        currentVerseText += string
    }

    nonisolated func parser(
        _ parser: XMLParser,
        didEndElement elementName: String,
        namespaceURI: String?,
        qualifiedName qName: String?
    ) {
        switch elementName.lowercased() {
        case "verse", "v", "vers":
            guard let number = currentVerseNumber else { return }
            let text = currentVerseText
                .replacingOccurrences(of: "\n", with: " ")
                .replacingOccurrences(of: "  ", with: " ")
                .trimmingCharacters(in: .whitespacesAndNewlines)
            if !text.isEmpty {
                currentVerses.append(BibleVerseIndex(number: number, text: text))
            }
            currentVerseNumber = nil
            currentVerseText = ""
        case "chapter", "c":
            flushChapter()
        case "book", "b", "biblebook":
            flushChapter()
            flushBook()
        default:
            break
        }
    }

    nonisolated private func bookNumber(in attributes: [String: String]) -> Int? {
        if let number = intAttribute(attributes, keys: ["number", "n", "bnumber", "id"]) {
            return number
        }
        let name = stringAttribute(attributes, keys: ["name", "bname", "title"]) ?? ""
        return BibleBookCatalog.matchBook(in: name)?.number
    }

    nonisolated private func intAttribute(_ attributes: [String: String], keys: [String]) -> Int? {
        guard let raw = stringAttribute(attributes, keys: keys) else { return nil }
        return Int(raw)
    }

    nonisolated private func stringAttribute(_ attributes: [String: String], keys: [String]) -> String? {
        for key in keys {
            guard let value = attributes.first(where: {
                $0.key.compare(key, options: .caseInsensitive) == .orderedSame
            })?.value else { continue }
            let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty { return trimmed }
        }
        return nil
    }

    nonisolated private func flushChapter() {
        guard let chapterNumber = currentChapterNumber else { return }
        if !currentVerses.isEmpty {
            currentChapters.append(
                BibleChapterIndex(
                    number: chapterNumber,
                    verses: currentVerses.sorted { $0.number < $1.number }
                )
            )
        }
        currentChapterNumber = nil
        currentVerses = []
    }

    nonisolated private func flushBook() {
        guard let bookNumber = currentBookNumber else { return }
        if !currentChapters.isEmpty {
            books.append(
                BibleBookIndex(
                    number: bookNumber,
                    chapters: currentChapters.sorted { $0.number < $1.number }
                )
            )
        }
        currentBookNumber = nil
        currentChapters = []
    }
}
