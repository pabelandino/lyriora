//
//  LyricSlideTextSpanTests.swift
//  LvoqShowTests
//

import Foundation
import Testing
@testable import LvoqShow

struct LyricSlideTextSpanTests {
    @Test func repeatedPhraseMapsToTheMatchingSlide() {
        let raw = """
        Verse
        Alive
        I was lost

        Chorus
        Alive
        """
        let first = LyricSlide(order: 0, text: "Alive", tag: .verse)
        let second = LyricSlide(order: 1, text: "I was lost", tag: .verse)
        let third = LyricSlide(order: 2, text: "Alive", tag: .chorus)
        let slides = [first, second, third]

        let firstRange = LyricSlideTextSpan.range(of: first, in: raw, slides: slides)
        let secondRange = LyricSlideTextSpan.range(of: second, in: raw, slides: slides)
        let thirdRange = LyricSlideTextSpan.range(of: third, in: raw, slides: slides)

        #expect(firstRange.map { String(raw[$0]) } == "Alive")
        #expect(secondRange.map { String(raw[$0]) } == "I was lost")
        #expect(thirdRange.map { String(raw[$0]) } == "Alive")
        if let firstRange, let thirdRange {
            #expect(firstRange.lowerBound < thirdRange.lowerBound)
        }
    }
}
