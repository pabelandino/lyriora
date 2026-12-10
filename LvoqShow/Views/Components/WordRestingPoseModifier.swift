//
//  WordRestingPoseModifier.swift
//  LvoqShow
//

import SwiftUI

/// Applies the settled typographic pose after the entrance transition has returned to identity.
struct LineRestingPoseModifier: ViewModifier {
    var alignment: PresentationTextHorizontalAlignment?
    var rotationDegrees: Double
    var maxWidth: CGFloat

    func body(content: Content) -> some View {
        if let alignment {
            content
                .frame(
                    maxWidth: maxWidth,
                    alignment: Alignment(horizontal: alignment.swiftUI, vertical: .center)
                )
                .rotationEffect(.degrees(rotationDegrees))
        } else {
            content
        }
    }
}

struct WordRestingPoseModifier: ViewModifier {
    var rotationDegrees: Double
    var offsetX: Double
    var offsetY: Double

    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(rotationDegrees))
            .offset(x: offsetX, y: offsetY)
    }
}
