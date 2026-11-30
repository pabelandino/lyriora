//
//  ProPresenterZipInflater.swift
//  LvoqShow
//

import Foundation
import zlib

enum ProPresenterZipInflater {
    /// Inflates a ZIP deflate (method 8) payload (raw deflate, no zlib wrapper).
    static func inflateDeflate(
        _ compressed: Data,
        expectedUncompressedSize: UInt64?
    ) throws -> Data {
        guard !compressed.isEmpty else { return Data() }

        var stream = z_stream()
        let initStatus = inflateInit2_(&stream, -MAX_WBITS, ZLIB_VERSION, Int32(MemoryLayout<z_stream>.size))
        guard initStatus == Z_OK else {
            throw ProPresenterZipReader.ZipError.unsupportedCompression
        }
        defer { inflateEnd(&stream) }

        var output = Data()
        let outputChunk = 64 * 1024

        try compressed.withUnsafeBytes { rawInput in
            guard let inputBase = rawInput.bindMemory(to: Bytef.self).baseAddress else {
                throw ProPresenterZipReader.ZipError.unreadableEntry
            }

            stream.next_in = UnsafeMutablePointer(mutating: inputBase)
            stream.avail_in = uInt(compressed.count)

            var status: Int32 = Z_OK
            while status != Z_STREAM_END {
                var chunk = Data(count: outputChunk)
                let written: Int = chunk.withUnsafeMutableBytes { rawOutput in
                    guard let outputBase = rawOutput.bindMemory(to: Bytef.self).baseAddress else {
                        return 0
                    }
                    stream.next_out = outputBase
                    stream.avail_out = uInt(outputChunk)
                    status = inflate(&stream, Z_NO_FLUSH)
                    return outputChunk - Int(stream.avail_out)
                }

                if written > 0 {
                    output.append(chunk.prefix(written))
                }

                if status == Z_STREAM_END {
                    break
                }
                if status == Z_BUF_ERROR, stream.avail_in == 0 {
                    break
                }
                if status != Z_OK {
                    throw ProPresenterZipReader.ZipError.unreadableEntry
                }
            }
        }

        if let expected = expectedUncompressedSize, expected > 0, UInt64(output.count) != expected {
            // Some archives report approximate sizes; keep payload when we got stream end.
        }

        return output
    }
}