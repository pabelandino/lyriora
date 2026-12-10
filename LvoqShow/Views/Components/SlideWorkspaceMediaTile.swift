//
//  SlideWorkspaceMediaTile.swift
//  LvoqShow
//

import SwiftUI

/// A slide-strip media tile (ProPresenter-style) shown alongside lyric slides in the workspace.
struct SlideWorkspaceMediaTile: View {
    let asset: MediaAsset
    let fileURL: URL
    var thumbnailWidth: CGFloat = 168
    var isSelected: Bool = false
    let onSelect: () -> Void

    private let cornerRadius: CGFloat = 14

    private var kindLabel: String {
        asset.kind == .video ? "Video" : "Image"
    }

    private var kindIcon: String {
        asset.kind == .video ? "film.fill" : "photo.fill"
    }

    var body: some View {
        Button(action: onSelect) {
            VStack(spacing: 0) {
                HStack(spacing: 6) {
                    Image(systemName: kindIcon)
                        .font(.caption2.weight(.bold))
                    Text(kindLabel)
                        .font(.caption2.weight(.bold))
                    Spacer(minLength: 0)
                    Text("MEDIA")
                        .font(.system(size: 8, weight: .heavy))
                        .foregroundStyle(.white.opacity(0.55))
                }
                .foregroundStyle(.white.opacity(0.9))
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .frame(maxWidth: .infinity)
                .background(Color.accentColor.opacity(0.35))

                ZStack {
                    mediaPreview
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                    LinearGradient(
                        colors: [.clear, .black.opacity(0.65)],
                        startPoint: .center,
                        endPoint: .bottom
                    )
                    .allowsHitTesting(false)

                    VStack {
                        Spacer(minLength: 0)
                        Text(asset.listLabel)
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.white)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 8)
                            .padding(.bottom, 8)
                    }
                    .allowsHitTesting(false)

                    if asset.kind == .video {
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 28, weight: .semibold))
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, .black.opacity(0.35))
                            .allowsHitTesting(false)
                    }
                }
                .aspectRatio(16 / 9, contentMode: .fit)
                .clipped()
            }
            .frame(width: thumbnailWidth)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .strokeBorder(
                        isSelected ? Color.accentColor.opacity(0.95) : Color.white.opacity(0.12),
                        lineWidth: isSelected ? 2.5 : 1
                    )
            }
            .shadow(color: .black.opacity(isSelected ? 0.35 : 0.18), radius: isSelected ? 10 : 4, y: 2)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(kindLabel) \(asset.listLabel)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    @ViewBuilder
    private var mediaPreview: some View {
        if asset.kind == .image {
            SlideWorkspaceMediaThumbnailImage(url: fileURL)
        } else if asset.isYouTubeLink,
                  let link = try? String(contentsOf: fileURL, encoding: .utf8),
                  let sourceURL = YouTubeLinkParser.normalizedURL(from: link),
                  let videoID = YouTubeLinkParser.videoID(from: sourceURL) {
            YouTubeThumbnailView(videoID: videoID)
        } else {
            SlideWorkspaceMediaVideoThumbnail(url: fileURL)
        }
    }
}

private struct SlideWorkspaceMediaThumbnailImage: View {
    let url: URL
    @State private var image: Image?

    var body: some View {
        Group {
            if let image {
                image
                    .resizable()
                    .scaledToFill()
            } else {
                Color.black.opacity(0.4)
            }
        }
        .task(id: url) {
            let thumbnailBudget = LocalImageDecoder.Tier.thumbnail.maxPixelSize
            if let cached = LocalImageCache.entry(for: url, maxPixelSize: thumbnailBudget) {
                image = cached.image
                return
            }
            let size = LocalImageDecoder.pixelSize(from: url) ?? .zero
            if let loaded = LocalImageDecoder.loadImage(from: url, tier: .thumbnail) {
                LocalImageCache.store(
                    image: loaded,
                    size: size,
                    for: url,
                    maxPixelSize: thumbnailBudget
                )
                image = loaded
            }
        }
    }
}

private struct SlideWorkspaceMediaVideoThumbnail: View {
    let url: URL
    @State private var image: Image?

    var body: some View {
        ZStack {
            Group {
                if let image {
                    image
                        .resizable()
                        .scaledToFill()
                } else {
                    Color.black.opacity(0.45)
                }
            }
        }
        .task(id: url) {
            let thumbnailBudget = LocalImageDecoder.Tier.thumbnail.maxPixelSize
            if let cached = LocalImageCache.entry(for: url, maxPixelSize: thumbnailBudget) {
                image = cached.image
                return
            }
            let metadata = await VideoAssetMetadataLoader.load(from: url)
            if let thumbnail = metadata.thumbnail {
                LocalImageCache.store(
                    image: thumbnail,
                    size: .zero,
                    for: url,
                    maxPixelSize: thumbnailBudget
                )
                image = thumbnail
            }
        }
    }
}