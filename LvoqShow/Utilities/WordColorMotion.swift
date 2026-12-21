//
//  WordColorMotion.swift
//  LvoqShow
//

import SwiftUI

/// Picks one solid color for a whole word. Letters never split across a gradient.
enum WordColorMotion {
    /// Bright solids that stay readable. The set is not a rainbow sweep.
    static let palette: [CodableColor] = [
        CodableColor(red: 0.96, green: 0.77, blue: 0.27),
        CodableColor(red: 1.00, green: 0.42, blue: 0.42),
        CodableColor(red: 0.43, green: 0.78, blue: 1.00),
        CodableColor(red: 0.49, green: 0.87, blue: 0.64),
        CodableColor(red: 0.79, green: 0.63, blue: 1.00)
    ]

    static func cues(
        words: [(line: Int, word: Int)],
        seed: UInt64
    ) -> [WordColorCue] {
        words.enumerated().map { index, word in
            let accent = palette[(index + Int(seed % UInt64(palette.count))) % palette.count]
            let blinks = (index + Int(seed % 3)).isMultiple(of: 2)
            let alternate: CodableColor?
            if blinks {
                alternate = nil
            } else {
                alternate = palette[(index + 2 + Int(seed % 5)) % palette.count]
            }
            return WordColorCue(
                lineIndex: word.line,
                wordIndex: word.word,
                accent: accent,
                alternate: alternate == accent ? palette[(index + 3) % palette.count] : alternate,
                blinks: blinks
            )
        }
    }

    static func solid(
        cue: WordColorCue?,
        enabled: Bool,
        base: CodableColor,
        time: TimeInterval,
        mood: LyricMotionMood,
        animating: Bool,
        reduceMotion: Bool
    ) -> CodableColor {
        guard enabled, let cue else { return base }
        guard animating, !reduceMotion else { return cue.accent }

        let phase = phase(time: time, cue: cue, mood: mood)
        if cue.blinks {
            return sin(phase * .pi * 2) > 0 ? cue.accent : base
        }
        if let alternate = cue.alternate {
            return Int(floor(phase)).isMultiple(of: 2) ? cue.accent : alternate
        }
        return cue.accent
    }

    static func color(
        cue: WordColorCue?,
        enabled: Bool,
        base: Color,
        time: TimeInterval,
        mood: LyricMotionMood,
        animating: Bool,
        reduceMotion: Bool
    ) -> Color {
        guard enabled, let cue else { return base }
        guard animating, !reduceMotion else { return cue.accent.color }

        let phase = phase(time: time, cue: cue, mood: mood)
        if cue.blinks {
            return sin(phase * .pi * 2) > 0 ? cue.accent.color : base
        }
        if let alternate = cue.alternate {
            return Int(floor(phase)).isMultiple(of: 2) ? cue.accent.color : alternate.color
        }
        return cue.accent.color
    }

    /// Full blink or color-change cycle. Joyful stays quicker than reflective, without strobing.
    private static func period(for mood: LyricMotionMood) -> TimeInterval {
        mood == .upbeat ? 1.30 : 2.90
    }

    private static func phase(time: TimeInterval, cue: WordColorCue, mood: LyricMotionMood) -> Double {
        time / period(for: mood) + Double(cue.wordIndex) * 0.41 + Double(cue.lineIndex) * 0.17
    }
}
