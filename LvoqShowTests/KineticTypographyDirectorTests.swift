//
//  KineticTypographyDirectorTests.swift
//  LvoqShowTests
//

import Foundation
import Testing
@testable import LvoqShow

@MainActor
struct KineticTypographyDirectorTests {
    @Test func longVerseSplitsIntoShortSlidesWithDifferentLayouts() {
        var slides = [LyricSlide(order: 0, text: verse, tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)

        #expect(slides.count >= 4)
        let compositions = slides.compactMap(\.typographyDirection?.composition)
        #expect(Set(compositions).count >= 3)
        for pair in zip(compositions, compositions.dropFirst()) {
            #expect(pair.0 != pair.1)
        }
        for slide in slides {
            let words = slide.text.split(whereSeparator: \.isWhitespace)
            #expect(words.count <= 4)
            #expect((slide.style?.maxFontSize ?? 0) >= 90)
        }
        let transitions = slides.compactMap(\.animationProfile?.transitionKind)
        #expect(Set(transitions).count >= 3)
    }

    @Test func contrastSlideSeparatesWordSizes() {
        var slides = [LyricSlide(order: 0, text: longLine, tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        let contrast = slides.first { $0.typographyDirection?.composition == .contrast }
        let scales = contrast?.typographyDirection?.poses.map(\.fontScale) ?? []
        #expect((scales.max() ?? 0) >= 1.8)
        #expect((scales.min() ?? 0) >= 0.85)
        #expect((scales.min() ?? 1) < (scales.max() ?? 1))
        #expect(contrast?.wordFontSizeOverrides.isEmpty == true)
    }

    @Test func upbeatMovesFasterThanSlowWithoutInventingTempo() {
        var upbeat = [LyricSlide(order: 0, text: "Be still and know", tag: .intro)]
        var slow = [LyricSlide(order: 0, text: "Be still and know", tag: .intro)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &upbeat, fallbackStyle: .default, seed: 0)
        KineticTypographyDirector.apply(mood: .slow, to: &slow, fallbackStyle: .default, seed: 0)

        let upbeatSpeed = upbeat[0].animationProfile?.transitionSpeed ?? 0
        let slowSpeed = slow[0].animationProfile?.transitionSpeed ?? 0
        #expect(upbeatSpeed > slowSpeed)
        #expect(slow[0].typographyDirection?.mood == .slow)
        #expect(upbeat[0].typographyDirection?.composition == .poster)
        #expect(upbeat[0].animationProfile?.transitionKind == .bounce)
        #expect(upbeat[0].animationProfile?.transitionWordStagger == true)
    }

    @Test func chorusSlidesKeepTheirTagAndChangeLayout() {
        var slides = [
            LyricSlide(order: 0, text: "Holy holy is the Lord", tag: .chorus),
            LyricSlide(order: 1, text: "Holy holy is the Lord", tag: .chorus)
        ]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)

        #expect(slides.count > 2)
        #expect(slides.allSatisfy { $0.tag == .chorus })
        let compositions = slides.compactMap(\.typographyDirection?.composition)
        #expect(compositions.first != compositions.dropFirst().first)
    }

    @Test func repeatedWordsShareRotation() {
        var slides = [LyricSlide(order: 0, text: "Faithful faithful Lord", tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        let poses = slides[0].typographyDirection?.poses ?? []
        let faithful = poses.filter { $0.wordIndex == 0 || $0.wordIndex == 1 }
        #expect(faithful.count == 2)
        #expect(faithful[0].rotationDegrees == faithful[1].rotationDegrees)
        #expect((slides[0].style?.maxFontSize ?? 0) >= 110)
        let composition = slides[0].typographyDirection?.composition
        #expect(composition == .poster || composition == .marquee)
    }

    @Test func compositionsStayInsideReadableLimits() {
        var slides = [
            LyricSlide(order: 0, text: "Grace upon grace", tag: .verse),
            LyricSlide(order: 1, text: "You are holy\nYou are worthy", tag: .bridge),
            LyricSlide(order: 2, text: "Amen", tag: .chorus),
            LyricSlide(order: 3, text: longLine, tag: .verse)
        ]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)

        for slide in slides {
            let direction = slide.typographyDirection
            #expect(direction != nil)
            #expect(abs(direction?.blockRotationDegrees ?? 99) <= 6)
            let steep = (direction?.poses ?? []).filter { abs($0.rotationDegrees) > 20 }
            #expect(steep.count <= 1)
            for pose in direction?.poses ?? [] {
                #expect(abs(pose.rotationDegrees) <= 90)
                #expect(abs(pose.offsetX) <= 120)
                #expect(abs(pose.offsetY) <= 80)
                #expect(pose.fontScale >= 0.85)
            }
            for line in direction?.lineTreatments ?? [] {
                #expect(abs(line.rotationDegrees) <= 4)
            }
            if let frame = slide.style?.textFrame, frame.isCustomPlacement {
                #expect(frame.centerX >= 0.40 && frame.centerX <= 0.60)
                #expect(frame.centerY >= 0.40 && frame.centerY <= 0.60)
            }
        }
    }

    @Test func restyleChangesOneSlideAndLeavesTheOthers() {
        var slides = [
            LyricSlide(order: 0, text: "I was lost", tag: .verse),
            LyricSlide(order: 1, text: "You picked me up", tag: .verse)
        ]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        let untouched = slides[0]
        KineticTypographyDirector.restyle(&slides[1], mood: .upbeat, fallbackStyle: .default, seed: 3)

        #expect(slides[0].typographyDirection == untouched.typographyDirection)
        #expect(slides[0].text == "I was lost")
        #expect(slides[1].text == "You picked me up")
        #expect(slides[1].typographyDirection != nil)
        #expect(slides.count == 2)
    }

    @Test func theSameSeedRepeatsAndAnotherSeedChangesThePass() {
        let source = [LyricSlide(order: 0, text: "The Lord is my light", tag: .verse)]
        var first = source
        var repeatPass = source
        var second = source
        KineticTypographyDirector.apply(mood: .upbeat, to: &first, fallbackStyle: .default, seed: 1)
        KineticTypographyDirector.apply(mood: .upbeat, to: &repeatPass, fallbackStyle: .default, seed: 1)
        KineticTypographyDirector.apply(mood: .upbeat, to: &second, fallbackStyle: .default, seed: 2)

        #expect(first[0].typographyDirection == repeatPass[0].typographyDirection)
        #expect(first[0].animationProfile?.transitionKind == repeatPass[0].animationProfile?.transitionKind)
        let sameLayout = first[0].typographyDirection?.composition == second[0].typographyDirection?.composition
        let sameEntrance = first[0].animationProfile?.transitionKind == second[0].animationProfile?.transitionKind
        let sameFace = first[0].style?.fontFamily == second[0].style?.fontFamily
        #expect(!(sameLayout && sameEntrance && sameFace))

        var verseSlides = [LyricSlide(order: 0, text: verse, tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &verseSlides, fallbackStyle: .default, seed: 7)
        let compositions = verseSlides.compactMap(\.typographyDirection?.composition)
        #expect(Set(compositions).count >= 3)
        for pair in zip(compositions, compositions.dropFirst()) {
            #expect(pair.0 != pair.1)
        }
        for slide in verseSlides {
            let steep = (slide.typographyDirection?.poses ?? []).filter { abs($0.rotationDegrees) > 20 }
            #expect(steep.count <= 1)
        }
    }

    @Test func splitPhrasesStaySplitAfterTheEditorRechunks() {
        let sectionID = UUID()
        let playID = UUID()
        let backgroundID = UUID()
        var slides = [
            LyricSlide(
                order: 0,
                text: verse,
                tag: .verse,
                sourceSectionID: sectionID,
                simplePlaySectionID: playID,
                backgroundMediaAssetID: backgroundID
            )
        ]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)

        let sections = LyricImportParser.sections(from: slides)
        var layoutStyle = SlideTextStyle.default
        layoutStyle.maxLinesPerSlide = 1
        let rechunks = LyricImportParser.makeSlides(from: sections, style: layoutStyle)
        let preserved = LyricSlideMetadataPreservation.apply(previousSlides: slides, to: rechunks)

        #expect(preserved.count == slides.count)
        #expect(preserved.count >= 4)
        #expect(preserved[0].simplePlaySectionID == playID)
        #expect(preserved.dropFirst().allSatisfy { $0.simplePlaySectionID == nil })
        #expect(preserved.allSatisfy { $0.backgroundMediaAssetID == backgroundID })
        for slide in preserved {
            #expect(slide.text.split(whereSeparator: \.isWhitespace).count <= 4)
            #expect(slide.typographyDirection != nil)
        }
        let compositions = preserved.compactMap(\.typographyDirection?.composition)
        for pair in zip(compositions, compositions.dropFirst()) {
            #expect(pair.0 != pair.1)
        }
    }

    @Test func aliveKeepsEveryPhraseInsteadOfRepeatingTheOpening() {
        let imported = LyricImportParser.parse(aliveLyric)
        var slides = imported.slides
        #expect(slides.count >= 2)
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)

        let sections = LyricImportParser.sections(from: slides)
        var layoutStyle = SlideTextStyle.default
        layoutStyle.maxLinesPerSlide = 1
        let rechunks = LyricImportParser.makeSlides(from: sections, style: layoutStyle)
        let preserved = LyricSlideMetadataPreservation.apply(previousSlides: slides, to: rechunks)
        let texts = preserved.map(\.text)

        #expect(Set(texts).count > 4)
        #expect(texts.filter { $0.localizedCaseInsensitiveContains("I was lost") }.count <= 2)
        let song = texts.joined(separator: " ")
        #expect(song.localizedCaseInsensitiveContains("picked me up"))
        #expect(song.localizedCaseInsensitiveContains("born again"))
        #expect(song.localizedCaseInsensitiveContains("Alive"))
        #expect(preserved.allSatisfy { $0.typographyDirection != nil })
    }

    @Test func directionSurvivesRechunkAndLegacySlidesOmitIt() throws {
        var previous = [LyricSlide(order: 0, text: "Be still", tag: .verse)]
        KineticTypographyDirector.apply(mood: .slow, to: &previous, fallbackStyle: .default, seed: 0)
        let rebuilt = [LyricSlide(order: 0, text: "Be still", tag: .verse)]
        let merged = LyricSlideMetadataPreservation.apply(previousSlides: previous, to: rebuilt)
        #expect(merged[0].typographyDirection == previous[0].typographyDirection)

        let bare = LyricSlide(order: 2, text: "Hi", tag: .verse)
        let data = try JSONEncoder().encode(bare)
        let decoded = try JSONDecoder().decode(LyricSlide.self, from: data)
        #expect(decoded.typographyDirection == nil)
    }

    @Test func reflectiveStaysSolemnAndKeepsVerticalWordsForTheFastMood() {
        let solemnFaces: Set<PresentationFontFamily> = [
            .georgia, .baskerville, .palatino, .systemSerif
        ]

        var verseSlides = [LyricSlide(order: 0, text: verse, tag: .verse)]
        KineticTypographyDirector.apply(mood: .slow, to: &verseSlides, fallbackStyle: .default, seed: 5)
        for slide in verseSlides {
            let direction = slide.typographyDirection
            #expect(direction?.composition == .marquee || direction?.composition == .flow)
            #expect(direction?.recipeID != "overlap")
            #expect((direction?.poses ?? []).allSatisfy { abs($0.rotationDegrees) < 0.01 })
            #expect((direction?.poses ?? []).allSatisfy { $0.offsetX == 0 && $0.offsetY == 0 })
            #expect((direction?.poses ?? []).allSatisfy { $0.fontScale >= 1 })
            #expect(solemnFaces.contains(slide.style?.fontFamily ?? .futura))
            #expect(slide.style?.fontWeight == .regular)
            #expect((slide.style?.maxFontSize ?? 0) >= 60)
            #expect((slide.style?.maxFontSize ?? 99) <= 80)
            #expect(slide.style?.minFontSize == slide.style?.maxFontSize)
            let kinds = slide.animationProfile?.transitionAssignments.map(\.kind) ?? []
            #expect(!kinds.isEmpty)
            #expect(kinds.allSatisfy { $0 == .fadeIn || $0 == .float })
            let speed = slide.animationProfile?.transitionSpeed ?? 0
            #expect(speed >= 1)
            #expect(speed < 1.35)
        }
        #expect(verseSlides.contains { $0.animationProfile?.transitionWordStagger == true })
        #expect(verseSlides.contains { $0.animationProfile?.transitionKind == .float })

        var chorusSlides = [
            LyricSlide(
                order: 0,
                text: "You are God, You are good You are life, You are love Alive alive alive in us",
                tag: .chorus
            )
        ]
        KineticTypographyDirector.apply(mood: .slow, to: &chorusSlides, fallbackStyle: .default, seed: 3)
        #expect(chorusSlides.count >= 3)
        let chorusRecipes = Set(chorusSlides.compactMap { $0.typographyDirection?.recipeID })
        #expect(chorusRecipes.isSubset(of: ["chorus", "breath", "tilt", "poster"]))
        #expect(chorusRecipes.count >= 2)
        for slide in chorusSlides {
            #expect(slide.tag == .chorus)
            #expect(slide.text.split(whereSeparator: \.isWhitespace).count <= 3)
            #expect(slide.typographyDirection?.composition == .marquee)
            #expect((slide.typographyDirection?.poses ?? []).allSatisfy { abs($0.rotationDegrees) < 0.01 })
            #expect((slide.typographyDirection?.poses ?? []).allSatisfy { $0.fontScale >= 1 })
            let kinds = slide.animationProfile?.transitionAssignments.map(\.kind) ?? []
            #expect(kinds.allSatisfy { $0 == .fadeIn || $0 == .float })
            #expect(solemnFaces.contains(slide.style?.fontFamily ?? .futura))
        }

        var fast = [LyricSlide(order: 0, text: verse, tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &fast, fallbackStyle: .default, seed: 0)
        #expect(fast.first?.typographyDirection?.composition != .overlap)
        let vertical = fast.filter { slide in
            (slide.typographyDirection?.poses ?? []).contains { abs($0.rotationDegrees) > 45 }
        }
        #expect(vertical.count <= 1)
        for slide in vertical {
            let steep = (slide.typographyDirection?.poses ?? []).filter { abs($0.rotationDegrees) > 45 }
            #expect(steep.allSatisfy { $0.offsetX > 0 })
            let words = slide.text.split(whereSeparator: \.isWhitespace).map(String.init)
            for pose in steep {
                let letters = words[pose.wordIndex].filter(\.isLetter)
                #expect(letters.count >= 4)
            }
        }
    }

    @Test func emptySlidesAreLeftAlone() {
        var slides = [LyricSlide(order: 0, text: "   ", tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        #expect(slides[0].typographyDirection == nil)
        #expect(slides[0].animationProfile == nil)
    }

    @Test func wordColorsStayOffUnlessRequested() {
        var slides = [LyricSlide(order: 0, text: "Holy holy Lord", tag: .chorus)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        #expect(slides.allSatisfy { $0.typographyDirection?.wordColorsEnabled == false })
        #expect(slides.allSatisfy { $0.typographyDirection?.wordColorCues.isEmpty == true })
    }

    @Test func wordColorsAssignOneSolidCuePerWord() {
        var slides = [LyricSlide(order: 0, text: "Holy holy Lord", tag: .chorus)]
        KineticTypographyDirector.apply(
            mood: .upbeat,
            to: &slides,
            fallbackStyle: .default,
            seed: 0,
            wordColorsEnabled: true
        )
        for slide in slides {
            let words = SlideTextTokenizer.parse(slide.text).totalWordCount
            let cues = slide.typographyDirection?.wordColorCues ?? []
            #expect(slide.typographyDirection?.wordColorsEnabled == true)
            #expect(cues.count == words)
            #expect(cues.allSatisfy { WordColorMotion.palette.contains($0.accent) })
            #expect(cues.allSatisfy { cue in
                cue.alternate.map { WordColorMotion.palette.contains($0) } ?? true
            })
        }
    }

    @Test func disablingWordColorsKeepsTheEstablishedTextColor() {
        var slides = [LyricSlide(order: 0, text: "Holy holy Lord", tag: .chorus)]
        KineticTypographyDirector.apply(
            mood: .slow,
            to: &slides,
            fallbackStyle: .default,
            seed: 2,
            wordColorsEnabled: true
        )
        let established = slides[0].style?.textColor
        KineticTypographyDirector.setWordColorsEnabled(false, on: &slides)
        #expect(slides.allSatisfy { $0.typographyDirection?.wordColorsEnabled == false })
        #expect(slides[0].style?.textColor == established)

        let cue = slides[0].typographyDirection?.wordColorCues.first
        let base = CodableColor(red: 1, green: 1, blue: 1)
        let resolved = WordColorMotion.solid(
            cue: cue,
            enabled: false,
            base: base,
            time: 1.2,
            mood: .slow,
            animating: true,
            reduceMotion: false
        )
        #expect(resolved == base)
    }

    @Test func enablingWordColorsLaterAssignsCuesWithoutRedesigning() {
        var slides = [LyricSlide(order: 0, text: "Holy holy Lord", tag: .chorus)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 4)
        let composition = slides[0].typographyDirection?.composition
        KineticTypographyDirector.setWordColorsEnabled(true, on: &slides, seed: 4)
        #expect(slides[0].typographyDirection?.composition == composition)
        #expect(slides[0].typographyDirection?.wordColorsEnabled == true)
        #expect(!(slides[0].typographyDirection?.wordColorCues.isEmpty ?? true))
    }

    @Test func legacyDirectionWithoutWordColorsDecodesAsDisabled() throws {
        let json = """
        {
          "mood": "slow",
          "recipeID": "breath",
          "recipeTitle": "Quiet",
          "composition": "flow",
          "blockRotationDegrees": 0,
          "poses": [],
          "lineTreatments": []
        }
        """.data(using: .utf8)!
        let decoded = try JSONDecoder().decode(SlideTypographyDirection.self, from: json)
        #expect(decoded.wordColorsEnabled == false)
        #expect(decoded.wordColorCues.isEmpty)
    }

    private var longLine: String {
        Array(repeating: "hallelujah", count: 16).joined(separator: " ")
    }

    private var aliveLyric: String {
        """
        [Verse 1]
        I was lost with a broken heart
        You picked me up, now I'm set apart
        From the ash, I am born again
        Forever safe in the Saviour's hands

        [Verse 2]
        You are more than my words could ever say
        You are Lord over all of my days
        I am found in the wonder of Your love
        Forever safe in the Saviour's hands

        [Chorus]
        You are God, You are good
        You are life, You are love
        Alive, alive, alive in us

        [Bridge]
        You are the first, You are the last
        You are the reason that I lift my hands
        """
    }

    private var verse: String {
        """
        I was lost with a broken heart
        You picked me up, now I'm set apart
        From the ash, I am born again
        Forever safe in the Saviour's hands
        """
    }
}
