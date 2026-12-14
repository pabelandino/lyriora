//
//  BibleBookCatalog.swift
//  Lyriora
//

import Foundation

struct BibleBookInfo: Identifiable, Sendable, Hashable {
    let number: Int
    let englishName: String
    let spanishName: String
    let portugueseName: String
    let chapterCount: Int
    let searchAliases: [String]

    var id: Int { number }

    /// Book title in the language of the app interface.
    var localizedName: String {
        switch AppLocalization.resolvedLocale.language.languageCode?.identifier {
        case "es": spanishName
        case "pt": portugueseName
        default: englishName
        }
    }

    func displayName(preferSpanish: Bool = true) -> String {
        preferSpanish ? spanishName : englishName
    }

    func formattedReference(chapter: Int, verse: Int? = nil, preferSpanish: Bool = true) -> String {
        let book = displayName(preferSpanish: preferSpanish)
        if let verse {
            return "\(book) \(chapter):\(verse)"
        }
        return "\(book) \(chapter)"
    }

    func localizedReference(chapter: Int, verse: Int? = nil) -> String {
        let book = localizedName
        if let verse {
            return "\(book) \(chapter):\(verse)"
        }
        return "\(book) \(chapter)"
    }
}

enum BibleBookCatalog {
    static let books: [BibleBookInfo] = [
        book(1, "Genesis", "Génesis", "Gênesis", 50, ["gen", "gn"]),
        book(2, "Exodus", "Éxodo", "Êxodo", 40, ["exod", "ex"]),
        book(3, "Leviticus", "Levítico", "Levítico", 27, ["lev", "lv"]),
        book(4, "Numbers", "Números", "Números", 36, ["num", "nm"]),
        book(5, "Deuteronomy", "Deuteronomio", "Deuteronômio", 34, ["deut", "dt"]),
        book(6, "Joshua", "Josué", "Josué", 24, ["jos", "js"]),
        book(7, "Judges", "Jueces", "Juízes", 21, ["jue", "jdg"]),
        book(8, "Ruth", "Rut", "Rute", 4, ["rt"]),
        book(9, "1 Samuel", "1 Samuel", "1 Samuel", 31, ["1 sam", "1sam"]),
        book(10, "2 Samuel", "2 Samuel", "2 Samuel", 24, ["2 sam", "2sam"]),
        book(11, "1 Kings", "1 Reyes", "1 Reis", 22, ["1 rey", "1 reyes", "1 kin", "1kin"]),
        book(12, "2 Kings", "2 Reyes", "2 Reis", 25, ["2 rey", "2 reyes", "2 kin", "2kin"]),
        book(13, "1 Chronicles", "1 Crónicas", "1 Crônicas", 29, ["1 cro", "1 cronicas", "1 chr", "1chr"]),
        book(14, "2 Chronicles", "2 Crónicas", "2 Crônicas", 36, ["2 cro", "2 cronicas", "2 chr", "2chr"]),
        book(15, "Ezra", "Esdras", "Esdras", 10, ["esd"]),
        book(16, "Nehemiah", "Nehemías", "Neemias", 13, ["neh", "ne"]),
        book(17, "Esther", "Ester", "Ester", 10, ["est"]),
        book(18, "Job", "Job", "Jó", 42, ["jb"]),
        book(19, "Psalms", "Salmos", "Salmos", 150, ["sal", "ps", "salmo"]),
        book(20, "Proverbs", "Proverbios", "Provérbios", 31, ["pro", "pr"]),
        book(21, "Ecclesiastes", "Eclesiastés", "Eclesiastes", 12, ["ecl", "ec"]),
        book(22, "Song of Solomon", "Cantares", "Cantares", 8, ["cant", "so"]),
        book(23, "Isaiah", "Isaías", "Isaías", 66, ["isa", "is"]),
        book(24, "Jeremiah", "Jeremías", "Jeremias", 52, ["jer", "jr"]),
        book(25, "Lamentations", "Lamentaciones", "Lamentações", 5, ["lam", "lm"]),
        book(26, "Ezekiel", "Ezequiel", "Ezequiel", 48, ["eze", "ez"]),
        book(27, "Daniel", "Daniel", "Daniel", 12, ["dan", "dn"]),
        book(28, "Hosea", "Oseas", "Oseias", 14, ["hos", "os"]),
        book(29, "Joel", "Joel", "Joel", 3, ["jl"]),
        book(30, "Amos", "Amós", "Amós", 9, ["am"]),
        book(31, "Obadiah", "Abdías", "Obadias", 1, ["abd", "ob"]),
        book(32, "Jonah", "Jonás", "Jonas", 4, ["jon", "jonas"]),
        book(33, "Micah", "Miqueas", "Miqueias", 7, ["mic", "miq"]),
        book(34, "Nahum", "Nahum", "Naum", 3, ["nah", "na"]),
        book(35, "Habakkuk", "Habacuc", "Habacuque", 3, ["hab", "habacuc"]),
        book(36, "Zephaniah", "Sofonías", "Sofonias", 3, ["sof", "zep", "zp"]),
        book(37, "Haggai", "Hageo", "Ageu", 2, ["hag", "hg"]),
        book(38, "Zechariah", "Zacarías", "Zacarias", 14, ["zac", "zec", "zc"]),
        book(39, "Malachi", "Malaquías", "Malaquias", 4, ["mal", "ml"]),
        book(40, "Matthew", "Mateo", "Mateus", 28, ["mat", "mt"]),
        book(41, "Mark", "Marcos", "Marcos", 16, ["mar", "mk", "mc"]),
        book(42, "Luke", "Lucas", "Lucas", 24, ["luc", "lk", "lc"]),
        book(43, "John", "Juan", "João", 21, ["jn", "jua"]),
        book(44, "Acts", "Hechos", "Atos", 28, ["hech", "hechos", "act", "hch"]),
        book(45, "Romans", "Romanos", "Romanos", 16, ["rom", "rm"]),
        book(46, "1 Corinthians", "1 Corintios", "1 Coríntios", 16, ["1 cor", "1cor"]),
        book(47, "2 Corinthians", "2 Corintios", "2 Coríntios", 13, ["2 cor", "2cor"]),
        book(48, "Galatians", "Gálatas", "Gálatas", 6, ["gal", "gl"]),
        book(49, "Ephesians", "Efesios", "Efésios", 6, ["efe", "eph", "ef"]),
        book(50, "Philippians", "Filipenses", "Filipenses", 4, ["fil", "php", "fp"]),
        book(51, "Colossians", "Colosenses", "Colossenses", 4, ["col", "cl"]),
        book(52, "1 Thessalonians", "1 Tesalonicenses", "1 Tessalonicenses", 5, ["1 tes", "1tes"]),
        book(53, "2 Thessalonians", "2 Tesalonicenses", "2 Tessalonicenses", 3, ["2 tes", "2tes"]),
        book(54, "1 Timothy", "1 Timoteo", "1 Timóteo", 6, ["1 tim", "1tim"]),
        book(55, "2 Timothy", "2 Timoteo", "2 Timóteo", 4, ["2 tim", "2tim"]),
        book(56, "Titus", "Tito", "Tito", 3, ["tit", "tt"]),
        book(57, "Philemon", "Filemón", "Filemom", 1, ["file", "phm", "flm"]),
        book(58, "Hebrews", "Hebreos", "Hebreus", 13, ["heb", "hb"]),
        book(59, "James", "Santiago", "Tiago", 5, ["san", "jas", "stg"]),
        book(60, "1 Peter", "1 Pedro", "1 Pedro", 5, ["1 ped", "1ped"]),
        book(61, "2 Peter", "2 Pedro", "2 Pedro", 3, ["2 ped", "2ped"]),
        book(62, "1 John", "1 Juan", "1 João", 5, ["1 juan", "1jn"]),
        book(63, "2 John", "2 Juan", "2 João", 1, ["2 juan", "2jn"]),
        book(64, "3 John", "3 Juan", "3 João", 1, ["3 juan", "3jn"]),
        book(65, "Jude", "Judas", "Judas", 1, ["jud", "jd"]),
        book(66, "Revelation", "Apocalipsis", "Apocalipse", 22, ["apo", "rev", "ap"])
    ]

    static func book(number: Int) -> BibleBookInfo? {
        books.first { $0.number == number }
    }

    static func matchBook(in query: String) -> BibleBookInfo? {
        let normalized = normalize(query)
        guard !normalized.isEmpty else { return nil }

        var best: (book: BibleBookInfo, score: Int)?
        for book in books {
            let candidates = ([book.englishName, book.spanishName, book.portugueseName] + book.searchAliases)
                .map(normalize)
                .filter { !$0.isEmpty }
            for candidate in candidates {
                let score: Int
                if candidate == normalized {
                    score = 1_000 + candidate.count
                } else if normalized.hasPrefix(candidate), candidate.count >= 2 {
                    score = 500 + candidate.count
                } else if candidate.hasPrefix(normalized), normalized.count >= 3 {
                    score = 100 + candidate.count
                } else {
                    continue
                }
                if best == nil || score > best!.score {
                    best = (book, score)
                }
            }
        }
        return best?.book
    }

    /// The query is a book name by itself, with no chapter or verse.
    static func exactBook(in query: String) -> BibleBookInfo? {
        let normalized = normalize(query)
        guard !normalized.isEmpty else { return nil }
        return books.first { book in
            let names = ([book.englishName, book.spanishName, book.portugueseName] + book.searchAliases).map(normalize)
            return names.contains(normalized)
        }
    }

    static func normalize(_ text: String) -> String {
        text
            .folding(options: [.diacriticInsensitive, .caseInsensitive], locale: .current)
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: ".", with: "")
            .replacingOccurrences(of: "  ", with: " ")
    }

    private static func book(
        _ number: Int,
        _ english: String,
        _ spanish: String,
        _ portuguese: String,
        _ chapters: Int,
        _ aliases: [String]
    ) -> BibleBookInfo {
        BibleBookInfo(
            number: number,
            englishName: english,
            spanishName: spanish,
            portugueseName: portuguese,
            chapterCount: chapters,
            searchAliases: aliases
        )
    }
}
