//
//  DefaultBackgroundCreditLabel.swift
//  LvoqShow
//

import SwiftUI

/// Attribution for the bundled Pexels photo. Shown as text beside the preview, not on the image.
struct DefaultBackgroundCreditLabel: View {
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text(L10n.Background.photoCredit)
                .foregroundStyle(.secondary)

            if let url = DefaultBackgroundSettings.bundledPhotoPageURL {
                Link(L10n.Background.photoCreditVisit, destination: url)
                    .accessibilityHint(L10n.Background.photoCreditVisitHelp)
            }
        }
        .font(.caption)
        .fixedSize(horizontal: false, vertical: true)
    }
}
