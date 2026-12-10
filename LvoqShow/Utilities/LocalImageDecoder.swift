//
//  LocalImageDecoder.swift
//  LvoqShow
//

import CoreGraphics
import Foundation
import ImageIO
import SwiftUI
#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

enum LocalImageDecoder {
    enum Tier: Sendable {
        case thumbnail
        case presentation

        var maxPixelSize: Int {
            switch self {
            case .thumbnail: 384
            case .presentation: 1920
            }
        }
    }

    static func pixelSize(from url: URL) -> CGSize? {
        let sourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let source = CGImageSourceCreateWithURL(url as CFURL, sourceOptions),
              let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let width = properties[kCGImagePropertyPixelWidth] as? CGFloat,
              let height = properties[kCGImagePropertyPixelHeight] as? CGFloat,
              width > 0, height > 0 else {
            return nil
        }
        return CGSize(width: width, height: height)
    }

    static func loadImage(from url: URL, tier: Tier = .presentation) -> Image? {
        guard let cgImage = downsampledCGImage(from: url, maxPixelSize: tier.maxPixelSize) else {
            return nil
        }
        #if canImport(UIKit)
        return Image(uiImage: UIImage(cgImage: cgImage))
        #elseif os(macOS)
        let size = NSSize(width: cgImage.width, height: cgImage.height)
        let nsImage = NSImage(cgImage: cgImage, size: size)
        return Image(nsImage: nsImage)
        #else
        return nil
        #endif
    }

    static func downsampledCGImage(from url: URL, maxPixelSize: Int) -> CGImage? {
        let sourceOptions = [kCGImageSourceShouldCache: false] as CFDictionary
        guard let source = CGImageSourceCreateWithURL(url as CFURL, sourceOptions) else {
            return nil
        }

        let maxSize = max(64, maxPixelSize)
        let thumbnailOptions = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceThumbnailMaxPixelSize: maxSize,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
        ] as CFDictionary

        return CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions)
    }

    /// Rough decoded byte cost for cache eviction (RGBA).
    static func estimatedCost(pixelSize: CGSize) -> Int {
        Int(max(1, pixelSize.width * pixelSize.height * 4))
    }
}