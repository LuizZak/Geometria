import Foundation
import Testing
import Geometria
import TestCommons

struct LineSegmentTests {
    typealias LineSegment = LineSegment2D
    typealias LineSegment3 = LineSegment3D

    @Test
    func codable() throws {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(LineSegment.self, from: data)

        #expect(sut == result)
    }

    @Test
    func equals() {
        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)) == LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)))
    }

    @Test
    func unequals() {
        #expect(LineSegment(start: .init(x: 999, y: 2), end: .init(x: 3, y: 5)) != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)))

        #expect(LineSegment(start: .init(x: 1, y: 999), end: .init(x: 3, y: 5)) != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)))

        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 999, y: 5)) != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)))

        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 999)) != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)))
    }

    @Test
    func hashable() {
        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue == LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue)

        #expect(LineSegment(start: .init(x: 999, y: 2), end: .init(x: 3, y: 5)).hashValue != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue)

        #expect(LineSegment(start: .init(x: 1, y: 999), end: .init(x: 3, y: 5)).hashValue != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue)

        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 999, y: 5)).hashValue != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue)

        #expect(LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 999)).hashValue != LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5)).hashValue)
    }

    @Test
    func category() {
        let sut = LineSegment(start: .zero, end: .one)

        #expect(sut.category == .lineSegment)
    }

    @Test
    func asLine() {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))

        let result = sut.asLine

        #expect(result.a == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 3, y: 5))
    }

    @Test
    func asRay() {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))

        let result = sut.asRay

        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 3, y: 5))
    }
}

// MARK: LineType Conformance

extension LineSegmentTests {
    @Test
    func a() {
        let sut = LineSegment(start: .zero, end: .one)

        #expect(sut.a == .zero)
    }

    @Test
    func b() {
        let sut = LineSegment(start: .zero, end: .one)

        #expect(sut.b == .one)
    }
}

// MARK: BoundableType Conformance

extension LineSegmentTests {
    @Test
    func bounds() {
        let sut = LineSegment(start: .init(x: 1, y: -2), end: .init(x: -3, y: 5))

        let result = sut.bounds

        #expect(result.minimum == .init(x: -3, y: -2))
        #expect(result.maximum == .init(x: 1, y: 5))
    }
}

// MARK: LineAdditive Conformance

extension LineSegmentTests {
    @Test
    func offsetBy() {
        let sut = LineSegment(x1: 1, y1: 2, x2: 3, y2: 5)

        let result = sut.offsetBy(.init(x: 7, y: 11))

        #expect(sut.lineSlope == result.lineSlope)
        #expect(result.start == .init(x: 8, y: 13))
        #expect(result.end == .init(x: 10, y: 16))
    }
}

// MARK: LineMultiplicative Conformance

extension LineSegmentTests {
    @Test
    func lengthSquared() {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))

        #expect(sut.lengthSquared == 13)
    }

    @Test
    func withPointsScaledBy() {
        let sut = LineSegment(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)

        let result = sut.withPointsScaledBy(factor)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.start == .init(x: 7, y: 22))
        #expect(result.end == .init(x: 21, y: 55))
    }

    @Test
    func withPointsScaledByAroundCenter() {
        let sut = LineSegment(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)
        let center = Vector2D(x: 5, y: 2)

        let result = sut.withPointsScaledBy(factor, around: center)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.start == .init(x: -23, y: 2.0))
        #expect(result.end == .init(x: -9.0, y: 35.0))
    }
}

// MARK: LineDivisible Conformance

extension LineSegmentTests {
    @Test
    func center() {
        let sut = LineSegment(x1: 1, y1: 2, x2: 3, y2: 5)

        let result = sut.center

        #expect(result.x == 2)
        #expect(result.y == 3.5)
    }

    @Test
    func center_zeroLine() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 0, y2: 0)

        let result = sut.center

        #expect(result.x == 0.0)
        #expect(result.y == 0.0)
    }

    @Test
    func center_mixedSigns() {
        let sut = LineSegment(x1: -2, y1: 2, x2: 5, y2: -7)

        let result = sut.center

        #expect(result.x == 1.5)
        #expect(result.y == -2.5)
    }
}

// MARK: LineFloatingPoint Conformance

extension LineSegmentTests {
    @Test
    func length() {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))

        #expect(abs(sut.length - 3.605551275463989) <= 1e-13)
    }

    @Test
    func asDirectionalRay() {
        let sut = LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 5))

        let result = sut.asDirectionalRay

        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
        #expect(result.angle == sut.angle)
    }

    @Test
    func containsProjectedNormalizedMagnitude() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(-.infinity))
        #expect(!sut.containsProjectedNormalizedMagnitude(-1))
        #expect(!sut.containsProjectedNormalizedMagnitude(-0.1))
        #expect(sut.containsProjectedNormalizedMagnitude(0))
        #expect(sut.containsProjectedNormalizedMagnitude(0.5))
        #expect(sut.containsProjectedNormalizedMagnitude(1))
        #expect(!sut.containsProjectedNormalizedMagnitude(1.1))
        #expect(!sut.containsProjectedNormalizedMagnitude(2))
        #expect(!sut.containsProjectedNormalizedMagnitude(.infinity))
    }

    @Test
    func containsProjectedNormalizedMagnitude_returnsFalseForNaN() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(.nan))
    }

    @Test
    func clampProjectedNormalizedMagnitude() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(sut.clampProjectedNormalizedMagnitude(-.infinity) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(-1) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(-0.1) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(0) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(0.5) == 0.5)
        #expect(sut.clampProjectedNormalizedMagnitude(1) == 1)
        #expect(sut.clampProjectedNormalizedMagnitude(1.1) == 1)
        #expect(sut.clampProjectedNormalizedMagnitude(2) == 1)
        #expect(sut.clampProjectedNormalizedMagnitude(.infinity) == 1)
    }

    @Test
    func distanceSquaredTo2D() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 1)

        #expect(abs(sut.distanceSquared(to: point) - 0.5) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastStart() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: -1, y: 0)

        #expect(abs(sut.distanceSquared(to: point) - 1) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastEnd() {
        let sut = LineSegment(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 1, y: 2)

        #expect(abs(sut.distanceSquared(to: point) - 1) <= 1e-15)
    }

    @Test
    func distanceSquaredTo3D() {
        let sut = LineSegment3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)

        #expect(abs(sut.distanceSquared(to: point) - 0.6666666666666667) <= 1e-15)
    }
}
