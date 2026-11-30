//
//  ProPresenterZipReader.swift
//  LvoqShow
//

import Foundation

struct ProPresenterZipEntry: Sendable, Equatable {
    let archivePath: String
    let entryName: String
    let dataOffset: UInt64
    let compressedSize: UInt64
    let uncompressedSize: UInt64
    let compressionMethod: UInt16
}

enum ProPresenterZipReader {
    private static let localHeaderSignature: UInt32 = 0x04034B50
    private static let centralHeaderSignature: UInt32 = 0x02014B50
    private static let endOfCentralDirectorySignature: UInt32 = 0x06054B50
    private static let zip64EndOfCentralDirectoryLocatorSignature: UInt32 = 0x07064B50
    private static let zip64EndOfCentralDirectorySignature: UInt32 = 0x06064B50
    private static let zip64Marker32: UInt32 = 0xFFFF_FFFF
    private static let zip64Marker16: UInt16 = 0xFFFF
    private static let copyChunkSize = 2 * 1024 * 1024
    private static let inMemoryThreshold: UInt64 = 4 * 1024 * 1024
    private static let supportedCompressionMethods: Set<UInt16> = [0, 8]

    private static func readUInt16LE(_ data: Data, at offset: Int) -> UInt16? {
        guard offset >= 0, offset + 2 <= data.count else { return nil }
        return UInt16(data[offset]) | (UInt16(data[offset + 1]) << 8)
    }

    private static func readUInt32LE(_ data: Data, at offset: Int) -> UInt32? {
        guard offset >= 0, offset + 4 <= data.count else { return nil }
        return UInt32(data[offset])
            | (UInt32(data[offset + 1]) << 8)
            | (UInt32(data[offset + 2]) << 16)
            | (UInt32(data[offset + 3]) << 24)
    }

    private static func readUInt64LE(_ data: Data, at offset: Int) -> UInt64? {
        guard offset >= 0, offset + 8 <= data.count else { return nil }
        return UInt64(data[offset])
            | (UInt64(data[offset + 1]) << 8)
            | (UInt64(data[offset + 2]) << 16)
            | (UInt64(data[offset + 3]) << 24)
            | (UInt64(data[offset + 4]) << 32)
            | (UInt64(data[offset + 5]) << 40)
            | (UInt64(data[offset + 6]) << 48)
            | (UInt64(data[offset + 7]) << 56)
    }

    static let mediaExtensions: Set<String> = [
        "mov", "mp4", "m4v", "mp3", "wav", "aiff", "aac",
        "jpg", "jpeg", "png", "heic", "gif", "webp", "tif", "tiff"
    ]

    /// Lists archive members by reading the ZIP central directory (near file end).
    static func listStoredEntries(from archiveURL: URL) throws -> [ProPresenterZipEntry] {
        if let catalog = try readCentralDirectoryCatalog(from: archiveURL), !catalog.isEmpty {
            return catalog
        }
        return try listStoredEntriesLinearFallback(from: archiveURL)
    }

    static func playlistIndexEntry(in entries: [ProPresenterZipEntry]) -> ProPresenterZipEntry? {
        entries.first { entry in
            let name = entry.entryName.lowercased()
            let path = entry.archivePath.lowercased()
            return name == "data" || path == "data" || path.hasSuffix("/data")
        }
    }

    static func entryMap(from entries: [ProPresenterZipEntry]) -> [String: ProPresenterZipEntry] {
        var map: [String: ProPresenterZipEntry] = [:]
        for entry in entries {
            if map[entry.entryName] == nil {
                map[entry.entryName] = entry
            }
        }
        return map
    }

    static func presentationEntry(named fileName: String, in entries: [ProPresenterZipEntry]) -> ProPresenterZipEntry? {
        let map = entryMap(from: entries)
        if let hit = map[fileName] {
            return hit
        }

        let normalized = fileName.lowercased()
        let presentationSuffix = "libraries/presentations/\(normalized)"
        return entries.first { entry in
            let entryName = entry.entryName.lowercased()
            let path = entry.archivePath.lowercased()
            return entryName == normalized
                || path == presentationSuffix
                || path.hasSuffix("/\(normalized)")
        }
    }

    static func isMediaEntryName(_ entryName: String) -> Bool {
        let ext = (entryName as NSString).pathExtension.lowercased()
        return mediaExtensions.contains(ext)
    }

    static func mediaKind(for entryName: String) -> MediaAssetKind? {
        let ext = (entryName as NSString).pathExtension.lowercased()
        switch ext {
        case "mov", "mp4", "m4v", "mp3", "wav", "aiff", "aac":
            return .video
        case "jpg", "jpeg", "png", "heic", "gif", "webp", "tif", "tiff":
            return .image
        default:
            return nil
        }
    }

    static func extractStoredEntry(
        _ entry: ProPresenterZipEntry,
        from archiveURL: URL,
        to destinationURL: URL
    ) throws {
        let uncompressed = try decompressEntry(entry, from: archiveURL)

        let fileManager = FileManager.default
        let folder = destinationURL.deletingLastPathComponent()
        if !fileManager.fileExists(atPath: folder.path) {
            try fileManager.createDirectory(at: folder, withIntermediateDirectories: true)
        }
        if fileManager.fileExists(atPath: destinationURL.path) {
            try fileManager.removeItem(at: destinationURL)
        }
        try uncompressed.write(to: destinationURL, options: .atomic)
    }

    static func loadSmallEntryData(
        _ entry: ProPresenterZipEntry,
        from archiveURL: URL
    ) throws -> Data {
        let payload = try decompressEntry(entry, from: archiveURL)
        guard UInt64(payload.count) <= inMemoryThreshold else {
            throw ZipError.entryTooLarge
        }
        return payload
    }

    enum ZipError: LocalizedError {
        case entryTooLarge
        case unreadableEntry
        case missingEntry
        case invalidArchive
        case unsupportedCompression

        var errorDescription: String? {
            switch self {
            case .entryTooLarge:
                "Archive entry is too large to load into memory."
            case .unreadableEntry:
                "Could not read an entry from the archive."
            case .missingEntry:
                "Requested archive entry was not found."
            case .invalidArchive:
                "The file is not a readable ZIP archive."
            case .unsupportedCompression:
                "This archive entry uses compression that is not supported yet."
            }
        }
    }

    private static func decompressEntry(
        _ entry: ProPresenterZipEntry,
        from archiveURL: URL
    ) throws -> Data {
        let compressed = try readCompressedPayload(entry, from: archiveURL)

        switch entry.compressionMethod {
        case 0:
            return compressed
        case 8:
            return try ProPresenterZipInflater.inflateDeflate(
                compressed,
                expectedUncompressedSize: entry.uncompressedSize
            )
        default:
            throw ZipError.unsupportedCompression
        }
    }

    private static func readCompressedPayload(
        _ entry: ProPresenterZipEntry,
        from archiveURL: URL
    ) throws -> Data {
        let handle = try FileHandle(forReadingFrom: archiveURL)
        defer { try? handle.close() }

        try handle.seek(toOffset: entry.dataOffset)
        guard let payload = try handle.read(upToCount: Int(entry.compressedSize)),
              payload.count == Int(entry.compressedSize) else {
            throw ZipError.unreadableEntry
        }
        return payload
    }

    // MARK: - Central directory

    private struct EndOfCentralDirectory {
        let centralDirectoryOffset: UInt64
        let centralDirectorySize: UInt64
        let entryCount: UInt16
    }

    private struct CentralDirectoryRecord {
        let archivePath: String
        let compressionMethod: UInt16
        let compressedSize: UInt64
        let uncompressedSize: UInt64
        let localHeaderOffset: UInt64
    }

    private static func readCentralDirectoryCatalog(from archiveURL: URL) throws -> [ProPresenterZipEntry]? {
        let handle = try FileHandle(forReadingFrom: archiveURL)
        defer { try? handle.close() }

        let fileSize = try FileManager.default.attributesOfItem(atPath: archiveURL.path)[.size] as? UInt64 ?? 0
        guard fileSize > 22 else { return nil }

        guard let eocd = try locateEndOfCentralDirectory(in: handle, fileSize: fileSize) else {
            return nil
        }

        try handle.seek(toOffset: eocd.centralDirectoryOffset)
        guard let directoryData = try handle.read(upToCount: Int(eocd.centralDirectorySize)),
              directoryData.count == Int(eocd.centralDirectorySize) else {
            throw ZipError.invalidArchive
        }

        var records: [CentralDirectoryRecord] = []
        var offset = 0

        while offset + 46 <= directoryData.count, records.count < Int(eocd.entryCount) {
            guard let signature = readUInt32LE(directoryData, at: offset),
                  signature == centralHeaderSignature else { break }

            let compressionMethod = UInt16(directoryData[offset + 10])
                | (UInt16(directoryData[offset + 11]) << 8)

            var compressedSize = UInt64(
                UInt32(directoryData[offset + 20])
                    | (UInt32(directoryData[offset + 21]) << 8)
                    | (UInt32(directoryData[offset + 22]) << 16)
                    | (UInt32(directoryData[offset + 23]) << 24)
            )
            var uncompressedSize = UInt64(
                UInt32(directoryData[offset + 24])
                    | (UInt32(directoryData[offset + 25]) << 8)
                    | (UInt32(directoryData[offset + 26]) << 16)
                    | (UInt32(directoryData[offset + 27]) << 24)
            )
            let fileNameLength = Int(
                UInt16(directoryData[offset + 28]) | (UInt16(directoryData[offset + 29]) << 8)
            )
            let extraLength = Int(
                UInt16(directoryData[offset + 30]) | (UInt16(directoryData[offset + 31]) << 8)
            )
            let commentLength = Int(
                UInt16(directoryData[offset + 32]) | (UInt16(directoryData[offset + 33]) << 8)
            )
            let diskStartNumber = UInt16(directoryData[offset + 34])
                | (UInt16(directoryData[offset + 35]) << 8)
            var localHeaderOffset = UInt64(
                UInt32(directoryData[offset + 42])
                    | (UInt32(directoryData[offset + 43]) << 8)
                    | (UInt32(directoryData[offset + 44]) << 16)
                    | (UInt32(directoryData[offset + 45]) << 24)
            )

            let nameStart = offset + 46
            let nameEnd = nameStart + fileNameLength
            guard nameEnd <= directoryData.count else { break }

            let archivePath = String(decoding: directoryData[nameStart..<nameEnd], as: UTF8.self)
            guard extraLength >= 0,
                  extraLength <= directoryData.count,
                  nameEnd <= directoryData.count - extraLength else { break }

            let extraStart = nameEnd
            let extraEnd = extraStart + extraLength
            if extraLength > 0 {
                let extra = Data(directoryData[extraStart..<extraEnd])
                let needsZip64 = compressedSize == UInt64(zip64Marker32)
                    || uncompressedSize == UInt64(zip64Marker32)
                    || localHeaderOffset == UInt64(zip64Marker32)
                    || diskStartNumber == zip64Marker16

                if needsZip64,
                   let zip64 = zip64ExtraFieldValues(
                    from: extra,
                    needsUncompressedSize: uncompressedSize == UInt64(zip64Marker32),
                    needsCompressedSize: compressedSize == UInt64(zip64Marker32),
                    needsLocalHeaderOffset: localHeaderOffset == UInt64(zip64Marker32),
                    needsDiskStartNumber: diskStartNumber == zip64Marker16
                   ) {
                    if let value = zip64.uncompressedSize { uncompressedSize = value }
                    if let value = zip64.compressedSize { compressedSize = value }
                    if let value = zip64.localHeaderOffset { localHeaderOffset = value }
                }
            }

            if supportedCompressionMethods.contains(compressionMethod), !archivePath.isEmpty {
                records.append(
                    CentralDirectoryRecord(
                        archivePath: archivePath,
                        compressionMethod: compressionMethod,
                        compressedSize: compressedSize,
                        uncompressedSize: uncompressedSize,
                        localHeaderOffset: localHeaderOffset
                    )
                )
            }

            guard commentLength >= 0,
                  commentLength <= directoryData.count,
                  extraEnd <= directoryData.count - commentLength else { break }
            offset = extraEnd + commentLength
        }

        var results: [ProPresenterZipEntry] = []
        for record in records {
            guard let dataOffset = try localFileDataOffset(
                localHeaderOffset: record.localHeaderOffset,
                in: handle
            ) else { continue }

            results.append(
                ProPresenterZipEntry(
                    archivePath: record.archivePath,
                    entryName: (record.archivePath as NSString).lastPathComponent,
                    dataOffset: dataOffset,
                    compressedSize: record.compressedSize,
                    uncompressedSize: record.uncompressedSize,
                    compressionMethod: record.compressionMethod
                )
            )
        }

        return results.isEmpty ? nil : results
    }

    private struct Zip64ExtraField {
        let uncompressedSize: UInt64?
        let compressedSize: UInt64?
        let localHeaderOffset: UInt64?
    }

    /// Parses ZIP extra field 0x0001 (Zip64 extended information).
    private static func zip64ExtraFieldValues(
        from extra: Data,
        needsUncompressedSize: Bool,
        needsCompressedSize: Bool,
        needsLocalHeaderOffset: Bool,
        needsDiskStartNumber: Bool
    ) -> Zip64ExtraField? {
        var cursor = 0
        while cursor + 4 <= extra.count {
            guard let headerID = readUInt16LE(extra, at: cursor),
                  let fieldDataSize = readUInt16LE(extra, at: cursor + 2) else { return nil }

            let dataSize = Int(fieldDataSize)
            cursor += 4
            guard dataSize > 0, cursor + dataSize <= extra.count else { break }

            if headerID == 0x0001 {
                var readOffset = cursor
                let blockEnd = cursor + dataSize

                var uncompressed: UInt64?
                var compressed: UInt64?
                var localOffset: UInt64?

                if needsUncompressedSize {
                    guard readOffset + 8 <= blockEnd,
                          let value = readUInt64LE(extra, at: readOffset) else { return nil }
                    uncompressed = value
                    readOffset += 8
                }
                if needsCompressedSize {
                    guard readOffset + 8 <= blockEnd,
                          let value = readUInt64LE(extra, at: readOffset) else { return nil }
                    compressed = value
                    readOffset += 8
                }
                if needsLocalHeaderOffset {
                    // Some ProPresenter exports use 24-byte Zip64 blocks (padding + offset at +16).
                    if !needsUncompressedSize,
                       !needsCompressedSize,
                       dataSize >= 24,
                       let value = readUInt64LE(extra, at: cursor + 16) {
                        localOffset = value
                        readOffset = cursor + 24
                    } else {
                        guard readOffset + 8 <= blockEnd,
                              let value = readUInt64LE(extra, at: readOffset) else { return nil }
                        localOffset = value
                        readOffset += 8
                    }
                }
                if needsDiskStartNumber {
                    guard readOffset + 4 <= blockEnd else { return nil }
                    readOffset += 4
                }

                return Zip64ExtraField(
                    uncompressedSize: uncompressed,
                    compressedSize: compressed,
                    localHeaderOffset: localOffset
                )
            }

            cursor += dataSize
        }
        return nil
    }

    private static func localFileDataOffset(localHeaderOffset: UInt64, in handle: FileHandle) throws -> UInt64? {
        try handle.seek(toOffset: localHeaderOffset)
        guard let header = try handle.read(upToCount: 30), header.count == 30 else { return nil }

        guard let signature = readUInt32LE(header, at: 0),
              signature == localHeaderSignature else { return nil }

        let nameLength = Int(UInt16(header[26]) | (UInt16(header[27]) << 8))
        let extraLength = Int(UInt16(header[28]) | (UInt16(header[29]) << 8))
        return localHeaderOffset + 30 + UInt64(nameLength + extraLength)
    }

    private static func locateEndOfCentralDirectory(in handle: FileHandle, fileSize: UInt64) throws -> EndOfCentralDirectory? {
        let maxTail = min(fileSize, UInt64(22 + 65535 + 1_048_576))
        try handle.seek(toOffset: fileSize - maxTail)
        guard let tail = try handle.read(upToCount: Int(maxTail)), tail.count >= 22 else { return nil }
        let tailBaseOffset = fileSize - UInt64(tail.count)

        for index in stride(from: tail.count - 22, through: 0, by: -1) {
            guard index + 22 <= tail.count,
                  let signature = readUInt32LE(tail, at: index),
                  signature == endOfCentralDirectorySignature else { continue }

            let entryCount16 = UInt16(tail[index + 8]) | (UInt16(tail[index + 9]) << 8)
            let totalEntryCount = UInt16(tail[index + 10]) | (UInt16(tail[index + 11]) << 8)
            var directorySize = UInt64(
                UInt32(tail[index + 12])
                    | (UInt32(tail[index + 13]) << 8)
                    | (UInt32(tail[index + 14]) << 16)
                    | (UInt32(tail[index + 15]) << 24)
            )
            var directoryOffset = UInt64(
                UInt32(tail[index + 16])
                    | (UInt32(tail[index + 17]) << 8)
                    | (UInt32(tail[index + 18]) << 16)
                    | (UInt32(tail[index + 19]) << 24)
            )
            var entryCount = UInt16(min(Int(totalEntryCount), Int(UInt16.max)))

            let needsZip64 = directoryOffset == UInt64(zip64Marker32)
                || directorySize == UInt64(zip64Marker32)
                || totalEntryCount == zip64Marker16
                || entryCount16 == zip64Marker16

            if needsZip64,
               let zip64 = try readZip64EndOfCentralDirectory(
                beforeEOCDIndex: index,
                in: tail,
                tailBaseOffset: tailBaseOffset,
                handle: handle
               ) {
                if directoryOffset == UInt64(zip64Marker32) {
                    directoryOffset = zip64.centralDirectoryOffset
                }
                if directorySize == UInt64(zip64Marker32) {
                    directorySize = zip64.centralDirectorySize
                }
                if totalEntryCount == zip64Marker16 || entryCount == zip64Marker16 {
                    entryCount = UInt16(min(zip64.entryCount, UInt64(UInt16.max)))
                }
            }

            guard directoryOffset < fileSize,
                  directorySize > 0,
                  directorySize < fileSize,
                  directoryOffset + directorySize <= fileSize else { continue }

            return EndOfCentralDirectory(
                centralDirectoryOffset: directoryOffset,
                centralDirectorySize: directorySize,
                entryCount: entryCount
            )
        }
        return nil
    }

    private struct Zip64EndOfCentralDirectory {
        let entryCount: UInt64
        let centralDirectorySize: UInt64
        let centralDirectoryOffset: UInt64
    }

    private static func readZip64EndOfCentralDirectory(
        beforeEOCDIndex eocdIndex: Int,
        in tail: Data,
        tailBaseOffset: UInt64,
        handle: FileHandle
    ) throws -> Zip64EndOfCentralDirectory? {
        let locatorSize = 20
        let searchStart = max(0, eocdIndex - 128)

        for index in stride(from: eocdIndex - locatorSize, through: searchStart, by: -1) {
            guard index >= 0, index + locatorSize <= tail.count,
                  let signature = readUInt32LE(tail, at: index),
                  signature == zip64EndOfCentralDirectoryLocatorSignature,
                  let zip64EOCDOffset = readUInt64LE(tail, at: index + 8) else { continue }
            guard zip64EOCDOffset < tailBaseOffset + UInt64(tail.count) else { continue }

            try handle.seek(toOffset: zip64EOCDOffset)
            guard let record = try handle.read(upToCount: 56), record.count == 56 else { return nil }

            guard let recordSignature = readUInt32LE(record, at: 0),
                  recordSignature == zip64EndOfCentralDirectorySignature,
                  let entryCount = readUInt64LE(record, at: 32),
                  let directorySize = readUInt64LE(record, at: 40),
                  let directoryOffset = readUInt64LE(record, at: 48) else { return nil }

            return Zip64EndOfCentralDirectory(
                entryCount: entryCount,
                centralDirectorySize: directorySize,
                centralDirectoryOffset: directoryOffset
            )
        }
        return nil
    }

    private static func listStoredEntriesLinearFallback(from archiveURL: URL) throws -> [ProPresenterZipEntry] {
        let handle = try FileHandle(forReadingFrom: archiveURL)
        defer { try? handle.close() }

        var results: [ProPresenterZipEntry] = []
        let fileSize = try FileManager.default.attributesOfItem(atPath: archiveURL.path)[.size] as? UInt64 ?? 0
        var offset: UInt64 = 0

        while offset + 30 < fileSize {
            try handle.seek(toOffset: offset)
            guard let headerData = try handle.read(upToCount: 30), headerData.count == 30 else { break }

            guard let signature = readUInt32LE(headerData, at: 0),
                  signature == localHeaderSignature else {
                offset += 4096
                continue
            }

            let compressionMethod = UInt16(headerData[8]) | (UInt16(headerData[9]) << 8)
            let compressedSize = UInt64(
                UInt32(headerData[18])
                    | (UInt32(headerData[19]) << 8)
                    | (UInt32(headerData[20]) << 16)
                    | (UInt32(headerData[21]) << 24)
            )
            let uncompressedSize = UInt64(
                UInt32(headerData[22])
                    | (UInt32(headerData[23]) << 8)
                    | (UInt32(headerData[24]) << 16)
                    | (UInt32(headerData[25]) << 24)
            )
            let fileNameLength = UInt16(headerData[26]) | (UInt16(headerData[27]) << 8)
            let extraLength = UInt16(headerData[28]) | (UInt16(headerData[29]) << 8)

            let nameLength = Int(fileNameLength)
            guard let nameData = try handle.read(upToCount: nameLength), nameData.count == nameLength else { break }
            let archivePath = String(decoding: nameData, as: UTF8.self)
            let entryName = (archivePath as NSString).lastPathComponent

            let extraBytes = Int(extraLength)
            if extraBytes > 0 {
                _ = try handle.read(upToCount: extraBytes)
            }

            let dataOffset = offset + 30 + UInt64(nameLength + extraBytes)

            if supportedCompressionMethods.contains(compressionMethod) {
                results.append(
                    ProPresenterZipEntry(
                        archivePath: archivePath,
                        entryName: entryName,
                        dataOffset: dataOffset,
                        compressedSize: compressedSize,
                        uncompressedSize: uncompressedSize,
                        compressionMethod: compressionMethod
                    )
                )
            }

            offset = dataOffset + max(compressedSize, 1)
        }

        return results
    }
}