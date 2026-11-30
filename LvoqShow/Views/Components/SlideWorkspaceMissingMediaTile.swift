//
//  SlideWorkspaceMissingMediaTile.swift
//  LvoqShow
//

import SwiftUI

struct SlideWorkspaceMissingMediaTile: View {
    let label: String
    var thumbnailWidth: CGFloat = 168

    private let cornerRadius: CGFloat = 14

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 6) {
                Image(systemName: "exclamationmark.triangle.fill")
                    .font(.caption2.weight(.bold))
                Text("Missing")
                    .font(.caption2.weight(.bold))
                Spacer(minLength: 0)
            }
            .foregroundStyle(.orange.opacity(0.95))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .frame(maxWidth: .infinity)
            .background(Color.orange.opacity(0.22))

            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.black.opacity(0.45))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .strokeBorder(Color.orange.opacity(0.35), style: StrokeStyle(lineWidth: 1, dash: [6, 4]))
                    }

                VStack(spacing: 8) {
                    Image(systemName: "film")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.orange.opacity(0.85))
                    Text(label)
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .lineLimit(3)
                        .padding(.horizontal, 8)
                    Text("Re-import playlist with media")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundStyle(.tertiary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 6)
                }
            }
            .aspectRatio(16 / 9, contentMode: .fit)
            .padding(8)
        }
        .frame(width: thumbnailWidth)
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .strokeBorder(Color.orange.opacity(0.25), lineWidth: 1)
        }
        .accessibilityLabel("Missing media \(label)")
    }
}