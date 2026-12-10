//
//  LocalImageCache.swift
//  LvoqShow
//

import CoreGraphics
import Foundation
import SwiftUI

enum LocalImageCache {
    private struct CacheKey: Hashable {
        let url: URL
        let maxPixelSize: Int
    }

    private struct Entry {
        let image: Image
        let size: CGSize
    }

    private static let thumbnailCache: NSCache<NSString, BoxedEntry> = {
        let cache = NSCache<NSString, BoxedEntry>()
        cache.countLimit = 256
        cache.totalCostLimit = 96 * 1_024 * 1_024
        return cache
    }()

    private static let presentationCache: NSCache<NSString, BoxedEntry> = {
        let cache = NSCache<NSString, BoxedEntry>()
        cache.countLimit = 8
        cache.totalCostLimit = 64 * 1_024 * 1_024
        return cache
    }()

    private final class BoxedEntry: NSObject {
        let entry: Entry

        init(entry: Entry) {
            self.entry = entry
        }
    }

    static func entry(
        for url: URL,
        maxPixelSize: Int = LocalImageDecoder.Tier.thumbnail.maxPixelSize
    ) -> (image: Image, size: CGSize)? {
        let key = cacheKey(url: url, maxPixelSize: maxPixelSize)
        guard let entry = cache(for: maxPixelSize).object(forKey: key)?.entry else {
            return nil
        }
        return (entry.image, entry.size)
    }

    static func store(image: Image, size: CGSize, for url: URL, maxPixelSize: Int) {
        let key = cacheKey(url: url, maxPixelSize: maxPixelSize)
        let entry = Entry(image: image, size: size)
        let cost = LocalImageDecoder.estimatedCost(
            pixelSize: size.width > 0 ? size : CGSize(width: CGFloat(maxPixelSize), height: CGFloat(maxPixelSize))
        )
        cache(for: maxPixelSize).setObject(BoxedEntry(entry: entry), forKey: key, cost: cost)
    }

    private static func cacheKey(url: URL, maxPixelSize: Int) -> NSString {
        "\(url.path)#\(maxPixelSize)" as NSString
    }

    private static func cache(for maxPixelSize: Int) -> NSCache<NSString, BoxedEntry> {
        if maxPixelSize <= LocalImageDecoder.Tier.thumbnail.maxPixelSize {
            return thumbnailCache
        }
        return presentationCache
    }

    #if DEBUG
    static func clearAllForTesting() {
        thumbnailCache.removeAllObjects()
        presentationCache.removeAllObjects()
    }
    #endif
}