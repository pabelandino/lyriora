//
//  SlideAttachedMediaCueView.swift
//  LvoqShow
//

import SwiftUI

struct SlideAttachedMediaCueView: View {
    let asset: MediaAsset
    let isSelected: Bool
    let onSelect: () -> Void

  private let cueWidth: CGFloat = 52

    var body: some View {
        Button(action: onSelect) {
            VStack(spacing: 6) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(asset.kind == .video ? Color.blue.opacity(0.22) : Color.green.opacity(0.22))

                    Image(systemName: asset.kind == .video ? "film.fill" : "photo.fill")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(width: cueWidth, height: cueWidth * 9 / 16)
                .overlay {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(isSelected ? Color.white.opacity(0.95) : Color.white.opacity(0.18), lineWidth: isSelected ? 2 : 1)
                }

                Text(asset.kind == .video ? "Video" : "Image")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                Text(asset.listLabel)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundStyle(.tertiary)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .frame(width: cueWidth + 8)
            }
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(asset.kind == .video ? "Video" : "Image") background \(asset.listLabel)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}