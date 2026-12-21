//
//  DefaultBackgroundCanvas.swift
//  LvoqShow
//

import SwiftUI

/// Default photo with the Settings blur and overlay. Slides use the same treatment.
struct DefaultBackgroundCanvas: View {
    let settings: DefaultBackgroundSettings
    /// Thumbnails skip blur so the small preview stays sharp, but still take the overlay.
    var appliesBlur: Bool = true

    var body: some View {
        if appliesBlur {
            BlurredBackgroundLayer(
                blurRadius: settings.blurRadius,
                overlayOpacity: settings.overlayOpacity
            ) {
                ConfigurableDefaultGradientView(settings: settings)
            }
        } else {
            ConfigurableDefaultGradientView(settings: settings)
                .overlay {
                    Color.black.opacity(settings.overlayOpacity)
                }
        }
    }
}
