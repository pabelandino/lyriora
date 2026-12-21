//
//  WordColorMotionTests.swift
//  LvoqShowTests
//

import Foundation
import Testing
@testable import LvoqShow

@MainActor
struct WordColorMotionTests {
    @Test func disabledColorUsesTheEstablishedBase() {
        let cue = WordColorCue(
            lineIndex: 0,
            wordIndex: 0,
            accent: WordColorMotion.palette[0],
            alternate: WordColorMotion.palette[1],
            blinks: false
        )
        let base = CodableColor(red: 0.2, green: 0.3, blue: 0.4)
        let resolved = WordColorMotion.solid(
            cue: cue,
            enabled: false,
            base: base,
            time: 0.8,
            mood: .upbeat,
            animating: true,
            reduceMotion: false
        )
        #expect(resolved == base)
    }

    @Test func blinkUsesOnlyTheBaseAndOneAccent() {
        let accent = WordColorMotion.palette[2]
        let cue = WordColorCue(
            lineIndex: 0,
            wordIndex: 1,
            accent: accent,
            alternate: nil,
            blinks: true
        )
        let base = CodableColor.white
        var seen = Set<String>()
        for step in 0..<32 {
            let resolved = WordColorMotion.solid(
                cue: cue,
                enabled: true,
                base: base,
                time: Double(step) * 0.12,
                mood: .upbeat,
                animating: true,
                reduceMotion: false
            )
            #expect(resolved == base || resolved == accent)
            seen.insert("\(resolved.red)-\(resolved.green)-\(resolved.blue)")
        }
        #expect(seen.count == 2)
    }

    @Test func colorChangeUsesTwoSolidAccents() {
        let accent = WordColorMotion.palette[0]
        let alternate = WordColorMotion.palette[3]
        let cue = WordColorCue(
            lineIndex: 1,
            wordIndex: 0,
            accent: accent,
            alternate: alternate,
            blinks: false
        )
        let base = CodableColor.black
        var seen = Set<String>()
        for step in 0..<32 {
            let resolved = WordColorMotion.solid(
                cue: cue,
                enabled: true,
                base: base,
                time: Double(step) * 0.28,
                mood: .slow,
                animating: true,
                reduceMotion: false
            )
            #expect(resolved == accent || resolved == alternate)
            #expect(resolved != base)
            seen.insert("\(resolved.red)-\(resolved.green)-\(resolved.blue)")
        }
        #expect(seen.count == 2)
    }

    @Test func reduceMotionHoldsOneSolidAccent() {
        let accent = WordColorMotion.palette[1]
        let cue = WordColorCue(
            lineIndex: 0,
            wordIndex: 0,
            accent: accent,
            alternate: WordColorMotion.palette[4],
            blinks: false
        )
        let resolved = WordColorMotion.solid(
            cue: cue,
            enabled: true,
            base: .white,
            time: 3,
            mood: .upbeat,
            animating: true,
            reduceMotion: true
        )
        #expect(resolved == accent)
    }

    @Test func cuesAreAssignedPerWord() {
        let words = [(line: 0, word: 0), (line: 0, word: 1), (line: 1, word: 0)]
        let cues = WordColorMotion.cues(words: words, seed: 9)
        #expect(cues.count == words.count)
        #expect(cues.map(\.wordIndex) == [0, 1, 0])
        #expect(cues.map(\.lineIndex) == [0, 0, 1])
    }
}
