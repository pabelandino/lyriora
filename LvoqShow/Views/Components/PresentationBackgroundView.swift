//
//  PresentationBackgroundView.swift
//  Lyriora
//

import AVFoundation
import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif

struct PresentationBackgroundView: View {
    let background: PresentationBackground?
    var defaultBackgroundSettings: DefaultBackgroundSettings = .default
    var contentMode: BackgroundContentMode = .fill
    var canvasSize: CGSize = PresentationLayout.referenceCanvasSize
    var sharedVideoPlayer: AVPlayer?
    var videoLoops: Bool = true
    var isVideoPlaying: Bool = true
    var videoStopToken: Int = 0
    var youtubePlayback: YouTubePlaybackController?

    var body: some View {
        GeometryReader { geometry in
            backgroundContent
                .frame(width: geometry.size.width, height: geometry.size.height)
                .clipped()
        }
    }

    @ViewBuilder
    private var backgroundContent: some View {
        if let background {
            switch background.kind {
            case .image:
                LocalFileImageBackground(
                    url: background.url,
                    defaultBackgroundSettings: defaultBackgroundSettings,
                    contentMode: contentMode,
                    canvasSize: canvasSize
                )
            case .video:
                if let youtubeVideoID = background.youtubeVideoID {
                    YouTubeEmbedBackgroundView(
                        videoID: youtubeVideoID,
                        isPlaying: isVideoPlaying,
                        stopToken: videoStopToken,
                        contentMode: contentMode,
                        canvasSize: canvasSize,
                        playback: youtubePlayback
                    )
                } else if let sharedVideoPlayer {
                    AVPlayerLayerView(
                        player: sharedVideoPlayer,
                        contentMode: contentMode,
                        canvasSize: canvasSize
                    )
                } else {
                    LoopingVideoBackground(
                        url: background.url,
                        contentMode: contentMode,
                        canvasSize: canvasSize
                    )
                }
            }
        } else {
            ConfigurableDefaultGradientView(settings: defaultBackgroundSettings)
        }
    }
}

struct LocalFileImageBackground: View {
    let url: URL
    var defaultBackgroundSettings: DefaultBackgroundSettings = .default
    var contentMode: BackgroundContentMode = .fill
    var canvasSize: CGSize = PresentationLayout.referenceCanvasSize

    @State private var image: Image?
    @State private var mediaSize: CGSize = .zero

    private var resolvedMode: ResolvedBackgroundContentMode {
        contentMode.resolved(mediaSize: mediaSize, canvasSize: canvasSize)
    }

    var body: some View {
        ZStack {
            Color.black

            if let image {
                switch resolvedMode {
                case .fill:
                    image
                        .resizable()
                        .scaledToFill()
                case .fit:
                    image
                        .resizable()
                        .scaledToFit()
                }
            } else {
                ConfigurableDefaultGradientView(settings: defaultBackgroundSettings)
            }
        }
        .task(id: url) {
            let presentationTier = LocalImageDecoder.Tier.presentation
            let pixelBudget = presentationTier.maxPixelSize
            if let cached = LocalImageCache.entry(for: url, maxPixelSize: pixelBudget) {
                image = cached.image
                mediaSize = cached.size
                return
            }

            let loadedSize = LocalImageDecoder.pixelSize(from: url) ?? .zero
            let loadedImage = LocalImageDecoder.loadImage(from: url, tier: presentationTier)
            if let loadedImage {
                LocalImageCache.store(
                    image: loadedImage,
                    size: loadedSize,
                    for: url,
                    maxPixelSize: pixelBudget
                )
            }
            image = loadedImage
            mediaSize = loadedSize
        }
    }

    static func loadImage(from url: URL) -> Image? {
        LocalImageDecoder.loadImage(from: url, tier: .presentation)
    }

    static func loadThumbnailImage(from url: URL) -> Image? {
        LocalImageDecoder.loadImage(from: url, tier: .thumbnail)
    }

    static func loadImageSize(from url: URL) -> CGSize? {
        LocalImageDecoder.pixelSize(from: url)
    }
}
