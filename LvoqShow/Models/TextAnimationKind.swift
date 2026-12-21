//
//  TextAnimationKind.swift
//  Lyriora
//

import Foundation

enum TextAnimationKind: String, Codable, CaseIterable, Identifiable, Sendable {
    case none
    case fadeIn
    case blink
    case blinkSemiRotate
    case pulse
    case bounce
    case wave
    case waveRotate
    case shake
    case slideUp
    case slideDown
    case slideLeft
    case slideRight
    case wiggle
    case popIn
    case elastic
    case float
    case heartbeat
    case jitter
    case typewriter
    case staggerFade
    case flipHorizontal
    case flipVertical
    case glowPulse
    case spin
    case zoomPulse
    /// Words arrive from alternating sides, tipped in depth, and settle.
    case assemble
    /// A small tilt and rise that settles into the resting composition.
    case tiltIn

    // Pro / lyric-video style effects
    case neonGlow
    case gradientNeon
    case echoTrail
    case vibrateEcho
    case chromaticShift
    case outlineStack
    case kineticSlam
    case glitchSlice
    case hudGlitch

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .none: AppLocalization.text("None")
        case .fadeIn: AppLocalization.text("Fade In")
        case .blink: AppLocalization.text("Blink")
        case .blinkSemiRotate: AppLocalization.text("Blink + Tilt")
        case .pulse: AppLocalization.text("Pulse")
        case .bounce: AppLocalization.text("Bounce")
        case .wave: AppLocalization.text("Wave")
        case .waveRotate: AppLocalization.text("Wave Rotate")
        case .shake: AppLocalization.text("Shake")
        case .slideUp: AppLocalization.text("Slide Up")
        case .slideDown: AppLocalization.text("Slide Down")
        case .slideLeft: AppLocalization.text("Slide Left")
        case .slideRight: AppLocalization.text("Slide Right")
        case .wiggle: AppLocalization.text("Wiggle")
        case .popIn: AppLocalization.text("Pop In")
        case .elastic: AppLocalization.text("Elastic")
        case .float: AppLocalization.text("Float")
        case .heartbeat: AppLocalization.text("Heartbeat")
        case .jitter: AppLocalization.text("Jitter")
        case .typewriter: AppLocalization.text("Typewriter")
        case .staggerFade: AppLocalization.text("Stagger Fade")
        case .flipHorizontal: AppLocalization.text("Flip H")
        case .flipVertical: AppLocalization.text("Flip V")
        case .glowPulse: AppLocalization.text("Glow Pulse")
        case .spin: AppLocalization.text("Spin")
        case .zoomPulse: AppLocalization.text("Zoom Pulse")
        case .assemble: AppLocalization.text("Assemble")
        case .tiltIn: AppLocalization.text("Tilt In")
        case .neonGlow: AppLocalization.text("Neon Glow")
        case .gradientNeon: AppLocalization.text("Gradient Neon")
        case .echoTrail: AppLocalization.text("Echo Trail")
        case .vibrateEcho: AppLocalization.text("Vibrate Echo")
        case .chromaticShift: AppLocalization.text("Chromatic")
        case .outlineStack: AppLocalization.text("Outline Stack")
        case .kineticSlam: AppLocalization.text("Kinetic Slam")
        case .glitchSlice: AppLocalization.text("Glitch Slice")
        case .hudGlitch: AppLocalization.text("HUD Glitch")
        }
    }

    var systemImage: String {
        switch self {
        case .none: "circle.slash"
        case .fadeIn: "sun.max"
        case .blink: "eye"
        case .blinkSemiRotate: "eye.trianglebadge.exclamationmark"
        case .pulse: "waveform.path"
        case .bounce: "arrow.up.and.down.circle"
        case .wave: "water.waves"
        case .waveRotate: "tornado"
        case .shake: "iphone.gen3.radiowaves.left.and.right"
        case .slideUp: "arrow.up"
        case .slideDown: "arrow.down"
        case .slideLeft: "arrow.left"
        case .slideRight: "arrow.right"
        case .wiggle: "scribble.variable"
        case .popIn: "sparkles"
        case .elastic: "figure.flexibility"
        case .float: "cloud"
        case .heartbeat: "heart"
        case .jitter: "bolt"
        case .typewriter: "keyboard"
        case .staggerFade: "square.stack.3d.down.forward"
        case .flipHorizontal: "arrow.left.and.right.righttriangle.left.righttriangle.right"
        case .flipVertical: "arrow.up.and.down.righttriangle.up.righttriangle.down"
        case .glowPulse: "light.max"
        case .spin: "arrow.triangle.2.circlepath"
        case .zoomPulse: "plus.magnifyingglass"
        case .assemble: "square.stack.3d.down.right"
        case .tiltIn: "angle"
        case .neonGlow: "lightbulb.max"
        case .gradientNeon: "rainbow"
        case .echoTrail: "square.3.layers.3d"
        case .vibrateEcho: "waveform.badge.magnifyingglass"
        case .chromaticShift: "camera.filters"
        case .outlineStack: "square.stack.3d.up"
        case .kineticSlam: "bolt.fill"
        case .glitchSlice: "tv"
        case .hudGlitch: "rectangle.dashed.badge.record"
        }
    }

    var usesProLayerRendering: Bool {
        switch self {
        case .neonGlow, .gradientNeon, .echoTrail, .vibrateEcho, .chromaticShift,
             .outlineStack, .kineticSlam, .glitchSlice, .hudGlitch:
            true
        default:
            false
        }
    }

    var isProEffect: Bool {
        usesProLayerRendering
    }

    static var proCases: [TextAnimationKind] {
        allCases.filter(\.isProEffect)
    }

    static var basicCases: [TextAnimationKind] {
        allCases.filter { !$0.isProEffect }
    }

    var supportsWholeSlide: Bool { true }

    var supportsWordScope: Bool { true }

    /// Transitions that spread a visual curve across words while sharing the same enter timing.
    var usesSpatialTransitionLayout: Bool {
        switch self {
        case .wave, .waveRotate, .staggerFade, .assemble:
            true
        default:
            false
        }
    }
}
