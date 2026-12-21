//
//  KineticTypographyDirector.swift
//  LvoqShow
//

import Foundation

/// Builds a full typographic treatment for every lyric slide.
///
/// Timing comes only from the joyful/reflective choice. Song documents do not
/// carry BPM, so this type never invents a tempo.
enum KineticTypographyDirector {
    struct Treatment: Equatable, Sendable {
        var style: SlideTextStyle
        var animation: SlideAnimationProfile
        var direction: SlideTypographyDirection
        var wordFontSizeOverrides: [WordFontSizeOverride]
    }

    private enum Recipe: String {
        case poster
        case marquee
        case overlap
        case contrast
        case breath
        case tilt
        case chorus

        var title: String {
            switch self {
            case .poster: "Poster stack"
            case .marquee: "Full-width line"
            case .overlap: "Overlapping words"
            case .contrast: "Size contrast"
            case .breath: "Quiet"
            case .tilt: "Soft tilt"
            case .chorus: "Chorus"
            }
        }

        func composition(wordCount: Int) -> TypographyComposition {
            switch self {
            case .poster: .poster
            case .marquee: .marquee
            case .overlap: .overlap
            case .contrast: .contrast
            case .breath: wordCount <= 5 ? .poster : .flow
            case .tilt: .flow
            case .chorus: wordCount <= 3 ? .marquee : .poster
            }
        }
    }

    private struct WordDraft {
        var line: Int
        var word: Int
        var text: String
        var token: String
        var scale: Double
        var rotation: Double
        var offsetX: Double
        var offsetY: Double
        var tracking: Double
        var weight: PresentationFontWeight?
        var transition: TextAnimationKind
    }

    /// Each call without a seed is a new pass. The same seed repeats a pass.
    static func apply(
        mood: LyricMotionMood,
        to slides: inout [LyricSlide],
        fallbackStyle: SlideTextStyle,
        seed: UInt64? = nil,
        wordColorsEnabled: Bool = false
    ) {
        let pass = PassStyle(seed: seed ?? UInt64.random(in: 1...UInt64.max), mood: mood)
        slides = expand(slides, mood: mood)
        for index in slides.indices {
            let slide = slides[index]
            let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: slide.text))
            guard !parsed.isEmpty else { continue }

            let treatment = treatment(
                for: slide,
                parsed: parsed,
                mood: mood,
                fallbackStyle: fallbackStyle,
                pass: pass,
                wordColorsEnabled: wordColorsEnabled
            )
            slides[index].style = treatment.style
            slides[index].animationProfile = treatment.animation
            slides[index].typographyDirection = treatment.direction
            slides[index].wordFontSizeOverrides = []
        }
    }

    /// Designs one slide again without splitting it or touching its neighbors.
    static func restyle(
        _ slide: inout LyricSlide,
        mood: LyricMotionMood,
        fallbackStyle: SlideTextStyle,
        seed: UInt64? = nil,
        wordColorsEnabled: Bool = false
    ) {
        let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: slide.text))
        guard !parsed.isEmpty else { return }
        let treatment = treatment(
            for: slide,
            parsed: parsed,
            mood: mood,
            fallbackStyle: fallbackStyle,
            pass: PassStyle(seed: seed ?? UInt64.random(in: 1...UInt64.max), mood: mood),
            wordColorsEnabled: wordColorsEnabled
        )
        slide.style = treatment.style
        slide.animationProfile = treatment.animation
        slide.typographyDirection = treatment.direction
        slide.wordFontSizeOverrides = []
    }

    static func treatment(
        for slide: LyricSlide,
        mood: LyricMotionMood,
        fallbackStyle: SlideTextStyle,
        seed: UInt64? = nil,
        wordColorsEnabled: Bool = false
    ) -> Treatment {
        let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: slide.text))
        return treatment(
            for: slide,
            parsed: parsed,
            mood: mood,
            fallbackStyle: fallbackStyle,
            pass: PassStyle(seed: seed ?? UInt64.random(in: 1...UInt64.max), mood: mood),
            wordColorsEnabled: wordColorsEnabled
        )
    }

    /// Turns word colors on or off without redesigning the slide.
    /// Turning them off leaves the established text color in place.
    static func setWordColorsEnabled(
        _ enabled: Bool,
        on slides: inout [LyricSlide],
        seed: UInt64 = 1
    ) {
        for index in slides.indices {
            setWordColorsEnabled(enabled, on: &slides[index], seed: seed &+ UInt64(index))
        }
    }

    static func setWordColorsEnabled(
        _ enabled: Bool,
        on slide: inout LyricSlide,
        seed: UInt64 = 1
    ) {
        guard var direction = slide.typographyDirection else { return }
        if enabled, direction.wordColorCues.isEmpty {
            let parsed = SlideTextTokenizer.parse(SlideTextMarkup.displayText(for: slide.text))
            let words = flatten(parsed).map { (line: $0.line, word: $0.word) }
            direction.wordColorCues = WordColorMotion.cues(words: words, seed: seed)
        }
        direction.wordColorsEnabled = enabled && !direction.wordColorCues.isEmpty
        slide.typographyDirection = direction
    }

    private static func treatment(
        for slide: LyricSlide,
        parsed: ParsedSlideText,
        mood: LyricMotionMood,
        fallbackStyle: SlideTextStyle,
        pass: PassStyle,
        wordColorsEnabled: Bool
    ) -> Treatment {
        let words = flatten(parsed)
        let recipe = pass.recipe(at: slide.order, tag: slide.tag)
        // Reflective slides stay on one horizontal line. A vertical stack or a
        // word turned on its side reads as sideways text once the motion is slow.
        let composition: TypographyComposition = mood == .slow
            ? (words.count <= 8 ? .marquee : .flow)
            : recipe.composition(wordCount: words.count)
        let base = baseFontSize(composition: composition, wordCount: words.count, mood: mood)
        let emphasis = emphasisTokens(in: words)
        let sidewaysAccent = composition == .overlap
            ? sidewaysAccentIndex(in: words, preferred: pass.accentIndex(wordCount: words.count, order: slide.order))
            : nil
        var drafts = words.enumerated().map { index, word in
            draft(
                word: word,
                index: index,
                wordCount: words.count,
                recipe: recipe,
                composition: composition,
                mood: mood,
                emphasis: emphasis,
                slideOrder: slide.order,
                pass: pass,
                sidewaysAccent: sidewaysAccent
            )
        }
        synchronizeRepeats(&drafts)
        if Set(words.map { normalize($0.text) }).count == 1, words.count > 3 {
            applyIndexRhythm(&drafts, mood: mood)
        }

        let blockRotation = 0.0
        let motion = motion(for: recipe, mood: mood)
        let speed = motion.speed
        let intensity = motion.intensity

        var style = slide.style ?? fallbackStyle
        style.isAdaptiveScalingEnabled = false
        style.minFontSize = mood == .slow ? base : min(30, base)
        style.maxFontSize = base
        style.lineSpacing = mood == .slow ? (composition == .poster ? 8 : 14) : (composition == .poster ? 0 : 4)
        style.fontWeight = mood == .upbeat ? .bold : .regular
        style.fontFamily = slideFamily(recipe: recipe, mood: mood, anchor: fallbackStyle.fontFamily, pass: pass)
        style.horizontalAlignment = .center
        style.verticalAlignment = .center
        if mood == .slow {
            style.horizontalPaddingRatio = 0.08
            style.verticalPaddingRatio = 0.08
        } else {
            style.horizontalPaddingRatio = composition == .poster || composition == .marquee ? 0.04 : style.horizontalPaddingRatio
            style.verticalPaddingRatio = composition == .poster ? 0.04 : style.verticalPaddingRatio
        }
        style.textFrame = textFrame(composition: composition, wordCount: words.count)

        var animation = SlideAnimationProfile()
        animation.transitionKind = drafts.first?.transition ?? .fadeIn
        animation.transitionIntensity = intensity
        animation.transitionSpeed = speed
        animation.transitionWordStagger = motion.stagger
        animation.effectFallback = mood == .upbeat && recipe == .breath && words.count <= 8 ? .float : .none
        animation.effectIntensity = 0.4
        animation.effectSpeed = mood == .upbeat ? 1.4 : 0.55
        animation.transitionAssignments = drafts.map { draft in
            TextAnimationAssignment(
                target: .word(line: draft.line, word: draft.word),
                kind: draft.transition,
                intensity: intensity,
                speed: speed
            )
        }
        animation.effectAssignments = effectAssignments(composition: composition, drafts: drafts, mood: mood)

        let direction = SlideTypographyDirection(
            mood: mood,
            recipeID: recipe.rawValue,
            recipeTitle: recipe.title,
            composition: composition,
            blockRotationDegrees: blockRotation,
            poses: drafts.map { draft in
                WordTypographyPose(
                    lineIndex: draft.line,
                    wordIndex: draft.word,
                    fontScale: draft.scale,
                    rotationDegrees: draft.rotation,
                    offsetX: draft.offsetX,
                    offsetY: draft.offsetY,
                    tracking: draft.tracking,
                    fontFamily: nil,
                    fontWeight: draft.weight
                )
            },
            lineTreatments: [],
            wordColorsEnabled: wordColorsEnabled,
            wordColorCues: wordColorsEnabled
                ? WordColorMotion.cues(
                    words: words.map { (line: $0.line, word: $0.word) },
                    seed: pass.seed &+ UInt64(slide.order)
                )
                : []
        )

        return Treatment(
            style: style,
            animation: animation,
            direction: direction,
            wordFontSizeOverrides: []
        )
    }

    private static func flatten(_ parsed: ParsedSlideText) -> [(line: Int, word: Int, text: String)] {
        parsed.lines.enumerated().flatMap { line, words in
            words.enumerated().map { word, text in (line, word, text) }
        }
    }

    /// Breaks a verse into short phrases so each slide can be its own composition.
    private static func expand(_ slides: [LyricSlide], mood: LyricMotionMood) -> [LyricSlide] {
        var result: [LyricSlide] = []
        var order = 0
        for slide in slides {
            let phrases = phrases(from: slide.text, mood: mood, tag: slide.tag)
            if phrases.isEmpty {
                var kept = slide
                kept.order = order
                result.append(kept)
                order += 1
                continue
            }
            for (offset, phrase) in phrases.enumerated() {
                result.append(
                    LyricSlide(
                        id: offset == 0 ? slide.id : UUID(),
                        order: order,
                        text: phrase,
                        tag: slide.tag,
                        sourceSectionID: slide.sourceSectionID,
                        simplePlaySectionID: offset == 0 ? slide.simplePlaySectionID : nil,
                        backgroundMediaAssetID: slide.backgroundMediaAssetID,
                        importedBackgroundMediaAssetID: slide.importedBackgroundMediaAssetID,
                        proPresenterLabel: slide.proPresenterLabel
                    )
                )
                order += 1
            }
        }
        return result
    }

    private static func phrases(from text: String, mood: LyricMotionMood, tag: LyricSlideTag) -> [String] {
        let words = SlideTextTokenizer
            .parse(SlideTextMarkup.displayText(for: text))
            .lines
            .flatMap { $0 }
        guard !words.isEmpty else { return [] }
        let isQuietChorus = mood == .slow && (tag == .chorus || tag == .tag)
        let limit = isQuietChorus ? 3 : (mood == .upbeat ? 4 : 5)
        if words.count <= limit {
            return [words.joined(separator: " ")]
        }

        let target = isQuietChorus ? 2 : (mood == .upbeat ? 3 : 4)
        var groups: [[String]] = []
        var index = 0
        while index < words.count {
            let remaining = words.count - index
            let take: Int
            if remaining <= limit {
                take = remaining
            } else {
                let windowEnd = min(index + limit, words.count)
                let punctuation = (index..<windowEnd).last { words[$0].contains(where: { ",.;:!?".contains($0) }) }
                if let punctuation, punctuation > index {
                    take = punctuation - index + 1
                } else {
                    take = target
                }
            }
            groups.append(Array(words[index..<(index + take)]))
            index += take
        }
        if groups.count >= 2, let orphan = groups.last, orphan.count == 1 {
            groups.removeLast()
            groups[groups.count - 1].append(contentsOf: orphan)
        }
        return groups.map { $0.joined(separator: " ") }
    }

    /// One generated pass. Seed 0 is the original arrangement; every other seed
    /// shifts the layouts, entrances, accent word, and typefaces together.
    private struct PassStyle {
        var seed: UInt64
        var mood: LyricMotionMood

        var shift: Int { Int(seed % 4) }
        var reversed: Bool { (seed / 4) % 2 == 1 }
        var rotationSign: Double { seed == 0 || (seed / 128) % 2 == 0 ? -1 : 1 }

        func recipe(at order: Int, tag: LyricSlideTag) -> Recipe {
            if mood == .slow {
                let cycle: [Recipe] = tag == .chorus || tag == .tag
                    ? [.chorus, .breath, .tilt, .poster]
                    : [.breath, .poster, .tilt, .contrast]
                let ordered = reversed ? Array(cycle.reversed()) : cycle
                return ordered[(order + shift) % ordered.count]
            }
            // The sideways word covers its neighbor and showed up on a quarter of
            // the slides, sometimes as the opening one. Keep it to a single late
            // slide so a short song usually never reaches it.
            let cycle: [Recipe] = [.poster, .marquee, .contrast]
            let ordered = reversed ? Array(cycle.reversed()) : cycle
            if order == sidewaysSlot {
                return .overlap
            }
            return ordered[(order + shift) % ordered.count]
        }

        /// Never the first slides. One slot per pass, a little later on some seeds.
        var sidewaysSlot: Int { 7 + Int((seed / 64) % 3) }

        var posterEntrance: TextAnimationKind {
            let options: [TextAnimationKind] = mood == .upbeat
                ? [.bounce, .popIn, .zoomPulse, .assemble]
                : [.fadeIn, .float, .tiltIn, .staggerFade]
            return options[Int((seed / 8) % UInt64(options.count))]
        }

        var marqueeEntrance: TextAnimationKind {
            let options: [TextAnimationKind] = mood == .upbeat
                ? [.slideLeft, .slideRight, .slideUp, .slideDown]
                : [.fadeIn, .float, .tiltIn]
            return options[Int((seed / 32) % UInt64(options.count))]
        }

        var contrastHeroEntrance: TextAnimationKind {
            let options: [TextAnimationKind] = mood == .upbeat
                ? [.zoomPulse, .bounce, .popIn]
                : [.fadeIn, .float]
            return options[Int((seed / 256) % UInt64(options.count))]
        }

        var contrastQuietEntrance: TextAnimationKind {
            let options: [TextAnimationKind] = mood == .upbeat
                ? [.slideUp, .float, .fadeIn]
                : [.float, .staggerFade]
            return options[Int((seed / 1024) % UInt64(options.count))]
        }

        func accentIndex(wordCount: Int, order: Int) -> Int {
            guard wordCount > 0 else { return 0 }
            if seed == 0 { return min(1, wordCount - 1) }
            return Int((seed &+ UInt64(order) &* 13) % UInt64(wordCount))
        }

        func heroIndex(wordCount: Int, order: Int) -> Int {
            guard wordCount > 0 else { return 0 }
            if seed == 0 { return 0 }
            return Int((seed &+ UInt64(order) &* 29) % UInt64(wordCount))
        }

        func font(for recipe: Recipe) -> PresentationFontFamily {
            let palette = mood == .upbeat ? Self.upbeatPalettes : Self.slowPalettes
            let chosen = palette[Int((seed / 16) % UInt64(palette.count))]
            let slot: Int
            switch recipe {
            case .poster: slot = 0
            case .chorus, .marquee: slot = 1
            case .breath, .overlap: slot = 2
            case .contrast, .tilt: slot = 3
            }
            return chosen[slot]
        }

        func flipped(_ kind: TextAnimationKind) -> TextAnimationKind {
            switch kind {
            case .slideLeft: .slideRight
            case .slideRight: .slideLeft
            case .slideUp: .slideDown
            case .slideDown: .slideUp
            default: kind
            }
        }

        private static let upbeatPalettes: [[PresentationFontFamily]] = [
            [.futura, .helveticaNeue, .gillSans, .avenirNext],
            [.didot, .avenirNext, .futura, .baskerville],
            [.gillSans, .didot, .helveticaNeue, .georgia],
            [.avenirNext, .americanTypewriter, .gillSans, .futura],
            [.baskerville, .futura, .trebuchetMS, .didot],
            [.helveticaNeue, .georgia, .avenirNext, .gillSans]
        ]

        private static let slowPalettes: [[PresentationFontFamily]] = [
            [.palatino, .georgia, .systemSerif, .baskerville],
            [.georgia, .palatino, .baskerville, .systemSerif],
            [.baskerville, .systemSerif, .palatino, .georgia],
            [.systemSerif, .georgia, .palatino, .baskerville]
        ]
    }

    private static func motion(
        for recipe: Recipe,
        mood: LyricMotionMood
    ) -> (speed: Double, intensity: Double, stagger: Bool) {
        guard mood == .upbeat else {
            // Still calmer than the fast pass, but quick enough that a line
            // does not feel stuck. Stagger keeps each word in place.
            switch recipe {
            case .chorus: return (1.15, 1, true)
            case .breath: return (1.05, 1, true)
            case .tilt: return (1.2, 1, false)
            case .poster: return (1.25, 1, false)
            case .contrast: return (1.1, 1, true)
            case .marquee, .overlap: return (1.15, 1, true)
            }
        }
        switch recipe {
        case .poster:
            return (1.55, 1.9, true)
        case .marquee:
            return (2.8, 1.95, false)
        case .overlap:
            return (1.35, 1.85, true)
        case .contrast:
            return (2.15, 1.75, true)
        case .breath, .tilt, .chorus:
            return (1.7, 1.6, true)
        }
    }

    private static func baseFontSize(
        composition: TypographyComposition,
        wordCount: Int,
        mood: LyricMotionMood
    ) -> Double {
        switch composition {
        case .poster:
            return mood == .upbeat ? 156 : 118
        case .marquee:
            return mood == .upbeat ? 132 : 68
        case .overlap:
            return mood == .upbeat ? 96 : 64
        case .contrast, .flow:
            if wordCount >= 8 { return mood == .upbeat ? 88 : 60 }
            return mood == .upbeat ? 112 : 64
        }
    }

    /// A real word, not a short connector. Tiny words turned sideways are the
    /// ones that land on top of the hero.
    private static func sidewaysAccentIndex(
        in words: [(line: Int, word: Int, text: String)],
        preferred: Int
    ) -> Int? {
        let candidates = words.enumerated().compactMap { index, word -> Int? in
            let token = normalize(word.text)
            guard token.count >= 4, !fillers.contains(token) else { return nil }
            return index
        }
        guard !candidates.isEmpty else { return nil }
        if candidates.contains(preferred) { return preferred }
        return candidates.min { lhs, rhs in
            let leftDistance = abs(lhs - preferred)
            let rightDistance = abs(rhs - preferred)
            if leftDistance == rightDistance { return lhs > rhs }
            return leftDistance < rightDistance
        }
    }

    private static func emphasisTokens(
        in words: [(line: Int, word: Int, text: String)]
    ) -> Set<String> {
        var counts: [String: Int] = [:]
        for word in words {
            let token = normalize(word.text)
            guard !token.isEmpty else { continue }
            counts[token, default: 0] += 1
        }
        var chosen = Set(counts.filter { $0.value >= 2 && !fillers.contains($0.key) }.keys)
        for word in words where isShouted(word.text) {
            let token = normalize(word.text)
            if !token.isEmpty { chosen.insert(token) }
        }
        if !chosen.isEmpty { return chosen }
        let candidates = words.filter { !fillers.contains(normalize($0.text)) && normalize($0.text).count >= 4 }
        guard let longest = candidates.max(by: { normalize($0.text).count < normalize($1.text).count }) else {
            return []
        }
        return [normalize(longest.text)]
    }

    private static func draft(
        word: (line: Int, word: Int, text: String),
        index: Int,
        wordCount: Int,
        recipe: Recipe,
        composition: TypographyComposition,
        mood: LyricMotionMood,
        emphasis: Set<String>,
        slideOrder: Int,
        pass: PassStyle,
        sidewaysAccent: Int? = nil
    ) -> WordDraft {
        let token = normalize(word.text)
        let isEmphasis = emphasis.contains(token)
        let isConnector = token.count <= 2 || fillers.contains(token)

        var scale = 1.0
        var rotation = 0.0
        var offsetX = 0.0
        var offsetY = 0.0
        var tracking = 0.0
        var weight: PresentationFontWeight?
        var transition: TextAnimationKind = .fadeIn

        if mood == .slow {
            scale = 1
            weight = .regular
            switch recipe {
            case .chorus:
                tracking = 0.8
                transition = .fadeIn
            case .breath:
                tracking = 0.6
                transition = .float
            case .contrast:
                tracking = 0.5
                transition = index.isMultiple(of: 2) ? .fadeIn : .float
            case .tilt:
                tracking = 0.7
                transition = .float
            case .poster, .marquee, .overlap:
                tracking = 0.55
                transition = .fadeIn
            }
            return WordDraft(
                line: word.line,
                word: word.word,
                text: word.text,
                token: token,
                scale: min(1.12, max(1, scale)),
                rotation: 0,
                offsetX: 0,
                offsetY: 0,
                tracking: min(2, max(0, tracking)),
                weight: weight,
                transition: transition
            )
        }

        switch composition {
        case .poster:
            scale = 1
            tracking = -0.8
            transition = pass.seed == 0 ? (mood == .upbeat ? .bounce : .fadeIn) : pass.posterEntrance
        case .marquee:
            scale = isConnector ? 0.82 : 1
            tracking = -1.6
            weight = isConnector ? .regular : nil
            let alternate = (slideOrder / 4) % 2 == 1
            if pass.seed == 0 {
                transition = mood == .upbeat ? (alternate ? .slideRight : .slideLeft) : .float
            } else {
                let entrance = pass.marqueeEntrance
                transition = alternate ? pass.flipped(entrance) : entrance
            }
        case .overlap:
            // A short word turned on its side reads as a stray syllable, and the
            // left column covers the hero. Only a real word goes vertical, on the right.
            if index == sidewaysAccent {
                scale = mood == .upbeat ? 1.35 : 1.15
                rotation = pass.rotationSign * (mood == .upbeat ? 82 : 28)
                offsetX = 1
                transition = .spin
            } else if index == 0 || isEmphasis {
                scale = mood == .upbeat ? 2.2 : 1.6
                transition = mood == .upbeat ? .popIn : .fadeIn
            } else {
                scale = mood == .upbeat ? 1.5 : 1.15
                transition = .fadeIn
            }
        case .contrast:
            let hero = pass.seed == 0 ? 0 : pass.heroIndex(wordCount: wordCount, order: slideOrder)
            let quiet = hero == wordCount - 1 ? 0 : wordCount - 1
            let isHero = pass.seed == 0
                ? (index == 0 || (isEmphasis && index != wordCount - 1))
                : index == hero
            let isQuiet = pass.seed == 0
                ? (index == wordCount - 1 || isConnector)
                : (index == quiet || (isConnector && index != hero))
            if isHero {
                scale = mood == .upbeat ? 2.05 : 1.9
                tracking = -1.2
                transition = pass.seed == 0 ? (mood == .upbeat ? .zoomPulse : .fadeIn) : pass.contrastHeroEntrance
            } else if isQuiet {
                scale = mood == .upbeat ? 1.0 : 0.8
                transition = pass.seed == 0 ? (mood == .upbeat ? .slideUp : .float) : pass.contrastQuietEntrance
            } else {
                scale = 1.05
                transition = mood == .upbeat ? .popIn : .fadeIn
            }
        case .flow:
            scale = isEmphasis ? 1.8 : 1
            transition = mood == .upbeat ? .slideUp : .fadeIn
        }

        return WordDraft(
            line: word.line,
            word: word.word,
            text: word.text,
            token: token,
            scale: min(3.2, max(0.85, scale)),
            rotation: min(90, max(-90, rotation)),
            offsetX: min(120, max(-120, offsetX)),
            offsetY: min(80, max(-80, offsetY)),
            tracking: min(2, max(-3, tracking)),
            weight: weight,
            transition: transition
        )
    }

    /// Repeated words share their entrance and angle. Scale stays positional so a
    /// line of the same word can still grow and shrink.
    private static func synchronizeRepeats(_ drafts: inout [WordDraft]) {
        var firstIndex: [String: Int] = [:]
        for index in drafts.indices {
            let token = drafts[index].token
            guard token.count > 1, !fillers.contains(token) else { continue }
            if let original = firstIndex[token] {
                drafts[index].rotation = drafts[original].rotation
                drafts[index].transition = drafts[original].transition
            } else {
                firstIndex[token] = index
            }
        }
    }

    /// A slide made of one repeated word gets a poster rhythm instead of one flat size.
    private static func applyIndexRhythm(_ drafts: inout [WordDraft], mood: LyricMotionMood) {
        guard mood == .upbeat, let last = drafts.indices.last else { return }
        let hero = drafts.count / 2
        for index in drafts.indices {
            if index == 0 || index == hero {
                drafts[index].scale = mood == .upbeat ? 2.4 : 1.22
            } else if index == last {
                drafts[index].scale = mood == .upbeat ? 0.9 : 0.9
            } else {
                drafts[index].scale = 1
            }
        }
    }

    private static func effectAssignments(
        composition: TypographyComposition,
        drafts: [WordDraft],
        mood: LyricMotionMood
    ) -> [TextAnimationAssignment] {
        guard mood == .upbeat, composition == .contrast || composition == .overlap else { return [] }
        guard let hero = drafts.enumerated().max(by: { $0.element.scale < $1.element.scale })?.element else {
            return []
        }
        return [
            TextAnimationAssignment(
                target: .word(line: hero.line, word: hero.word),
                kind: .kineticSlam,
                intensity: 0.85,
                speed: 1.6
            )
        ]
    }

    private static func textFrame(composition: TypographyComposition, wordCount: Int) -> SlideTextFrame {
        if wordCount >= 14 {
            return SlideTextFrame(centerX: 0.5, centerY: 0.5, widthRatio: 0.9, isCustomPlacement: true)
        }
        switch composition {
        case .poster, .marquee:
            return SlideTextFrame(centerX: 0.5, centerY: 0.5, widthRatio: 0.92, isCustomPlacement: true)
        case .overlap:
            return SlideTextFrame(centerX: 0.5, centerY: 0.48, widthRatio: 0.9, isCustomPlacement: true)
        case .contrast, .flow:
            return SlideTextFrame(centerX: 0.5, centerY: 0.5, widthRatio: 0.92, isCustomPlacement: true)
        }
    }

    private static func slideFamily(
        recipe: Recipe,
        mood: LyricMotionMood,
        anchor: PresentationFontFamily,
        pass: PassStyle
    ) -> PresentationFontFamily {
        if pass.seed != 0 {
            return pass.font(for: recipe)
        }
        if mood == .slow {
            switch recipe {
            case .chorus: return .palatino
            case .breath: return .georgia
            case .tilt: return .systemSerif
            case .poster: return .baskerville
            case .contrast: return .palatino
            case .marquee, .overlap: return .georgia
            }
        }
        switch recipe {
        case .poster, .chorus: return .futura
        case .marquee: return .helveticaNeue
        case .overlap: return .gillSans
        case .contrast: return .avenirNext
        case .breath, .tilt: return .georgia
        }
    }

    private static func isShouted(_ word: String) -> Bool {
        let letters = word.filter(\.isLetter)
        guard letters.count >= 3 else { return word.contains("!") }
        return letters == letters.uppercased() || word.contains("!")
    }

    private static func normalize(_ word: String) -> String {
        word.lowercased().filter(\.isLetter)
    }

    private static let fillers: Set<String> = [
        "a", "an", "the", "and", "of", "to", "in", "on", "for", "with", "that", "this",
        "my", "your", "our", "me", "we", "you", "is", "are", "de", "la", "el", "y", "que",
        "en", "un", "una", "los", "las", "del", "al", "mi", "tu", "te", "se", "es", "por",
        "con", "lo", "le", "su"
    ]
}
