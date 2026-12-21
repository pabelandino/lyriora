//
//  TextFrameGeometryTests.swift
//  LvoqShowTests
//

import CoreGraphics
import Foundation
import Testing
@testable import LvoqShow

struct TextFrameGeometryTests {
    private let canvas = CGSize(width: 1280, height: 720)

    @Test func automaticCenter_matchesAlignmentInsideTheMargins() {
        let block = CGSize(width: 200, height: 80)
        let centered = TextFrameGeometry.automaticCenter(
            blockSize: block,
            canvas: canvas,
            horizontalAlignment: .center,
            verticalAlignment: .center,
            horizontalPaddingRatio: 0.06,
            verticalPaddingRatio: 0.06
        )
        #expect(abs(centered.x - 640) < 0.5)
        #expect(abs(centered.y - 360) < 0.5)

        let leadingTop = TextFrameGeometry.automaticCenter(
            blockSize: block,
            canvas: canvas,
            horizontalAlignment: .leading,
            verticalAlignment: .top,
            horizontalPaddingRatio: 0.06,
            verticalPaddingRatio: 0.06
        )
        #expect(abs(leadingTop.x - (76.8 + 100)) < 0.5)
        #expect(abs(leadingTop.y - (43.2 + 40)) < 0.5)
    }

    @Test func snap_pullsTheCenterAndReportsGuides() {
        let content = TextFrameGeometry.contentRect(
            canvas: canvas,
            horizontalPaddingRatio: 0.06,
            verticalPaddingRatio: 0.06
        )
        let snapped = TextFrameGeometry.snap(
            center: CGPoint(x: 646, y: 300),
            size: CGSize(width: 200, height: 80),
            canvas: canvas,
            contentRect: content,
            threshold: 10
        )

        #expect(abs(snapped.center.x - 640) < 0.5)
        #expect(abs(snapped.center.y - 300) < 0.5)
        #expect(snapped.guides.contains { $0.orientation == .vertical && abs($0.position - 640) < 0.5 })
        #expect(!snapped.guides.contains { $0.orientation == .horizontal })
    }

    @Test func snap_leavesADistantCenterAlone() {
        let content = TextFrameGeometry.contentRect(
            canvas: canvas,
            horizontalPaddingRatio: 0,
            verticalPaddingRatio: 0
        )
        let snapped = TextFrameGeometry.snap(
            center: CGPoint(x: 400, y: 200),
            size: CGSize(width: 100, height: 40),
            canvas: canvas,
            contentRect: content,
            threshold: 8
        )

        #expect(abs(snapped.center.x - 400) < 0.5)
        #expect(abs(snapped.center.y - 200) < 0.5)
        #expect(snapped.guides.isEmpty)
    }

    @MainActor
    @Test func posterMeasurement_usesTheStackedHeightRatherThanOneLine() {
        var slides = [LyricSlide(order: 0, text: "tu corazón", tag: .verse)]
        KineticTypographyDirector.apply(mood: .upbeat, to: &slides, fallbackStyle: .default, seed: 0)
        let slide = slides[0]
        let style = slide.style ?? .default
        let configuration = PresentationTextConfiguration(style: style)
        let canvas = CGSize(width: 1920, height: 1080)
        let plain = TextFrameGeometry.measuredBlockSize(
            text: slide.text,
            fontSize: CGFloat(style.maxFontSize),
            configuration: configuration,
            maxWidth: 1700
        )
        let poster = TextFrameGeometry.measuredBlockSize(
            text: slide.text,
            fontSize: CGFloat(style.maxFontSize),
            configuration: configuration,
            maxWidth: 1700,
            typographyDirection: slide.typographyDirection
        )

        #expect(slide.typographyDirection?.composition == .poster)
        #expect(poster.height > plain.height * 1.6)
        #expect(poster.height < canvas.height)
    }

    @Test func cornerResize_keepsTheOppositeCorner() {
        let configuration = PresentationTextConfiguration(style: .default)
        let startRect = CGRect(x: 200, y: 160, width: 240, height: 80)
        let draft = TextFrameGeometry.resizeDraft(
            text: "Amen",
            configuration: configuration,
            canvas: canvas,
            startFontSize: 40,
            startWidthRatio: nil,
            startRect: startRect,
            handle: .bottomTrailing,
            translation: CGSize(width: 80, height: 40),
            snapThreshold: 0
        )

        #expect(draft.fontSize > 40)
        let anchor = TextFrameGeometry.Handle.bottomTrailing.anchor(in: startRect)
        let moved = TextFrameGeometry.Handle.bottomTrailing.anchor(in: draft.boxRect)
        #expect(abs(moved.x - anchor.x) < 1.5)
        #expect(abs(moved.y - anchor.y) < 1.5)
    }

    @Test func sideResize_setsAFixedWidthWithoutChangingTheFont() throws {
        let configuration = PresentationTextConfiguration(style: .default)
        let startRect = CGRect(x: 400, y: 280, width: 480, height: 120)
        let draft = TextFrameGeometry.resizeDraft(
            text: "One line of lyrics",
            configuration: configuration,
            canvas: canvas,
            startFontSize: 48,
            startWidthRatio: nil,
            startRect: startRect,
            handle: .trailing,
            translation: CGSize(width: -160, height: 30),
            snapThreshold: 0
        )

        #expect(abs(draft.fontSize - 48) < 0.5)
        let ratio = try #require(draft.widthRatio)
        #expect(ratio < 480 / 1280)
        #expect(ratio >= SlideTextFrame.minimumWidthRatio)
    }

    @Test func legacyStyle_decodesWithoutATextFrame() throws {
        let encoded = try JSONEncoder().encode(SlideTextStyle.default)
        let object = try #require(JSONSerialization.jsonObject(with: encoded) as? [String: Any])
        var stripped = object
        stripped.removeValue(forKey: "textFrame")
        let data = try JSONSerialization.data(withJSONObject: stripped)
        let decoded = try JSONDecoder().decode(SlideTextStyle.self, from: data)

        #expect(decoded.textFrame == .automatic)
        #expect(decoded.fontSize == SlideTextStyle.default.fontSize)
    }

    @Test func preset_matchesKindsWithoutCopyingPlacement() {
        let preset = TextAnimationStylePreset.adoracion
        var profile = preset.appliedProfile()
        #expect(preset.matchesKinds(of: profile))

        profile.effectIntensity = 0.4
        #expect(preset.matchesKinds(of: profile))

        profile.transitionAssignments = [
            TextAnimationAssignment(target: .line(0), kind: .fadeIn)
        ]
        #expect(!preset.matchesKinds(of: profile))
    }
}

private extension TextFrameGeometry.ResizeDraft {
    var boxRect: CGRect {
        CGRect(
            x: center.x - boxSize.width / 2,
            y: center.y - boxSize.height / 2,
            width: boxSize.width,
            height: boxSize.height
        )
    }
}
