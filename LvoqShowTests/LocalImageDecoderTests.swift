//
//  LocalImageDecoderTests.swift
//  LvoqShowTests
//

import CoreGraphics
import Foundation
import ImageIO
import Testing
@testable import LvoqShow

struct LocalImageDecoderTests {

    @Test func thumbnailTier_capsDecodedPixelDimensions() throws {
        let url = try makeTemporaryJPEG(width: 4_000, height: 3_000)

        let fullPixels = LocalImageDecoder.pixelSize(from: url)
        #expect(fullPixels?.width == 4_000)
        #expect(fullPixels?.height == 3_000)

        let thumbnailCGImage = LocalImageDecoder.downsampledCGImage(
            from: url,
            maxPixelSize: LocalImageDecoder.Tier.thumbnail.maxPixelSize
        )
        let thumbnail = try #require(thumbnailCGImage)
        #expect(thumbnail.width <= LocalImageDecoder.Tier.thumbnail.maxPixelSize)
        #expect(thumbnail.height <= LocalImageDecoder.Tier.thumbnail.maxPixelSize)

        let decodedArea = thumbnail.width * thumbnail.height
        let fullArea = 4_000 * 3_000
        #expect(decodedArea < fullArea / 10)

        try? FileManager.default.removeItem(at: url)
    }

    private func makeTemporaryJPEG(width: Int, height: Int) throws -> URL {
        let colorSpace = CGColorSpaceCreateDeviceRGB()
        guard let context = CGContext(
            data: nil,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: 0,
            space: colorSpace,
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        ) else {
            throw TestError.failedToCreateContext
        }

        context.setFillColor(CGColor(red: 0.2, green: 0.5, blue: 0.9, alpha: 1))
        context.fill(CGRect(x: 0, y: 0, width: width, height: height))

        guard let image = context.makeImage() else {
            throw TestError.failedToCreateImage
        }

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent("lvoqshow-decoder-\(UUID().uuidString).jpg")

        guard let destination = CGImageDestinationCreateWithURL(url as CFURL, "public.jpeg" as CFString, 1, nil) else {
            throw TestError.failedToCreateDestination
        }

        CGImageDestinationAddImage(destination, image, nil)
        guard CGImageDestinationFinalize(destination) else {
            throw TestError.failedToWriteJPEG
        }

        return url
    }

    private enum TestError: Error {
        case failedToCreateContext
        case failedToCreateImage
        case failedToCreateDestination
        case failedToWriteJPEG
    }
}