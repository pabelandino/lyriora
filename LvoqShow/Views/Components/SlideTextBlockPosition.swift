//
//  SlideTextBlockPosition.swift
//  LvoqShow
//

import SwiftUI

/// Places a text block on the slide canvas using its resting frame.
struct SlideTextBlockPosition<Content: View>: View {
    let metrics: TextFrameGeometry.Metrics
    let canvasSize: CGSize
    var alignment: Alignment
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .frame(
                width: max(metrics.boxSize.width, 1),
                height: max(metrics.boxSize.height, 1),
                alignment: alignment
            )
            .position(metrics.center)
            .frame(width: canvasSize.width, height: canvasSize.height)
    }
}
