import Foundation
import Testing
import Geometria
import TestCommons

struct LineTests {
    typealias Line = Line2D
    typealias Line3 = Line3D

    @Test
    func codable() throws {
        let sut = Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5))
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(Line.self, from: data)

        #expect(sut == result)
    }

    @Test
    func equals() {
        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)) == Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))
    }

    @Test
    func unequals() {
        #expect(Line(a: .init(x: 999, y: 2), b: .init(x: 3, y: 5)) != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Line(a: .init(x: 1, y: 999), b: .init(x: 3, y: 5)) != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 999, y: 5)) != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 999)) != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))
    }

    @Test
    func hashable() {
        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue == Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Line(a: .init(x: 999, y: 2), b: .init(x: 3, y: 5)).hashValue != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Line(a: .init(x: 1, y: 999), b: .init(x: 3, y: 5)).hashValue != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 999, y: 5)).hashValue != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 999)).hashValue != Line(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)
    }

    @Test
    func category() {
        let sut = Line(a: .zero, b: .one)

        #expect(sut.category == .line)
    }
}

// MARK: LineAdditive Conformance

extension LineTests {
    @Test
    func offsetBy() {
        let sut = Line(x1: 1, y1: 2, x2: 3, y2: 5)

        let result = sut.offsetBy(.init(x: 7, y: 11))

        #expect(sut.lineSlope == result.lineSlope)
        #expect(result.a == .init(x: 8, y: 13))
        #expect(result.b == .init(x: 10, y: 16))
    }
}

// MARK: LineMultiplicative Conformance

extension LineTests {
    @Test
    func withPointsScaledBy() {
        let sut = Line(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)

        let result = sut.withPointsScaledBy(factor)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.a == .init(x: 7, y: 22))
        #expect(result.b == .init(x: 21, y: 55))
    }

    @Test
    func withPointsScaledByAroundCenter() {
        let sut = Line(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)
        let center = Vector2D(x: 5, y: 2)

        let result = sut.withPointsScaledBy(factor, around: center)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.a == .init(x: -23, y: 2.0))
        #expect(result.b == .init(x: -9.0, y: 35.0))
    }
}

// MARK: LineFloatingPoint Conformance

extension LineTests {
    @Test
    func containsProjectedNormalizedMagnitude() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(sut.containsProjectedNormalizedMagnitude(-.infinity))
        #expect(sut.containsProjectedNormalizedMagnitude(-1))
        #expect(sut.containsProjectedNormalizedMagnitude(-0.1))
        #expect(sut.containsProjectedNormalizedMagnitude(0))
        #expect(sut.containsProjectedNormalizedMagnitude(0.5))
        #expect(sut.containsProjectedNormalizedMagnitude(1))
        #expect(sut.containsProjectedNormalizedMagnitude(1.1))
        #expect(sut.containsProjectedNormalizedMagnitude(2))
        #expect(sut.containsProjectedNormalizedMagnitude(.infinity))
    }

    @Test
    func containsProjectedNormalizedMagnitude_returnsFalseForNaN() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(.nan))
    }

    @Test
    func clampProjectedNormalizedMagnitude() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(sut.clampProjectedNormalizedMagnitude(-.infinity) == -.infinity)
        #expect(sut.clampProjectedNormalizedMagnitude(-1) == -1)
        #expect(sut.clampProjectedNormalizedMagnitude(-0.1) == -0.1)
        #expect(sut.clampProjectedNormalizedMagnitude(0) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(0.5) == 0.5)
        #expect(sut.clampProjectedNormalizedMagnitude(1) == 1)
        #expect(sut.clampProjectedNormalizedMagnitude(1.1) == 1.1)
        #expect(sut.clampProjectedNormalizedMagnitude(2) == 2)
        #expect(sut.clampProjectedNormalizedMagnitude(.infinity) == .infinity)
    }
}
