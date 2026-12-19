import Foundation
import Testing
import Geometria
import TestCommons

struct RayTests {
    typealias Ray = Ray2D
    typealias Ray3 = Ray3D

    @Test
    func codable() throws {
        let sut = Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5))
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(Ray.self, from: data)

        #expect(sut == result)
    }

    @Test
    func equals() {
        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)) == Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))
    }

    @Test
    func unequals() {
        #expect(Ray(start: .init(x: 999, y: 2), b: .init(x: 3, y: 5)) != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Ray(start: .init(x: 1, y: 999), b: .init(x: 3, y: 5)) != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 999, y: 5)) != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))

        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 999)) != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)))
    }

    @Test
    func hashable() {
        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue == Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Ray(start: .init(x: 999, y: 2), b: .init(x: 3, y: 5)).hashValue != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Ray(start: .init(x: 1, y: 999), b: .init(x: 3, y: 5)).hashValue != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 999, y: 5)).hashValue != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)

        #expect(Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 999)).hashValue != Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5)).hashValue)
    }

    @Test
    func category() {
        let sut = Ray(start: .zero, b: .one)

        #expect(sut.category == .ray)
    }

    @Test
    func asLine() {
        let sut = Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5))

        let result = sut.asLine

        #expect(result.a == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 3, y: 5))
    }
}

// MARK: LineType Conformance

extension RayTests {
    @Test
    func a() {
        let sut = Ray(start: .zero, b: .one)

        #expect(sut.a == .zero)
    }
}

// MARK: LineAdditive Conformance

extension RayTests {
    @Test
    func offsetBy() {
        let sut = Ray(x1: 1, y1: 2, x2: 3, y2: 5)

        let result = sut.offsetBy(.init(x: 7, y: 11))

        #expect(sut.lineSlope == result.lineSlope)
        #expect(result.start == .init(x: 8, y: 13))
        #expect(result.b == .init(x: 10, y: 16))
    }
}

// MARK: LineMultiplicative Conformance

extension RayTests {
    @Test
    func withPointsScaledBy() {
        let sut = Ray(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)

        let result = sut.withPointsScaledBy(factor)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.start == .init(x: 7, y: 22))
        #expect(result.b == .init(x: 21, y: 55))
    }

    @Test
    func withPointsScaledByAroundCenter() {
        let sut = Ray(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)
        let center = Vector2D(x: 5, y: 2)

        let result = sut.withPointsScaledBy(factor, around: center)

        assertEqual(result.lineSlope, sut.lineSlope * factor, accuracy: 1e-16)
        #expect(result.start == .init(x: -23, y: 2.0))
        #expect(result.b == .init(x: -9.0, y: 35.0))
    }
}

// MARK: LineFloatingPoint Conformance

extension RayTests {
    @Test
    func asDirectionalRay() {
        let sut = Ray(start: .init(x: 1, y: 2), b: .init(x: 3, y: 5))

        let result = sut.asDirectionalRay

        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
        #expect(result.angle == sut.angle)
    }

    @Test
    func containsProjectedNormalizedMagnitude() {
        let sut = Ray(x: 0, y: 0, dx: 1, dy: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(-.infinity))
        #expect(!sut.containsProjectedNormalizedMagnitude(-1))
        #expect(!sut.containsProjectedNormalizedMagnitude(-0.1))
        #expect(sut.containsProjectedNormalizedMagnitude(0))
        #expect(sut.containsProjectedNormalizedMagnitude(0.5))
        #expect(sut.containsProjectedNormalizedMagnitude(1))
        #expect(sut.containsProjectedNormalizedMagnitude(1.1))
        #expect(sut.containsProjectedNormalizedMagnitude(2))
        #expect(sut.containsProjectedNormalizedMagnitude(.infinity))
    }

    @Test
    func containsProjectedNormalizedMagnitude_returnsFalseForNaN() {
        let sut = Ray(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(.nan))
    }

    @Test
    func clampProjectedNormalizedMagnitude() {
        let sut = Ray(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(sut.clampProjectedNormalizedMagnitude(-.infinity) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(-1) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(-0.1) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(0) == 0)
        #expect(sut.clampProjectedNormalizedMagnitude(0.5) == 0.5)
        #expect(sut.clampProjectedNormalizedMagnitude(1) == 1)
        #expect(sut.clampProjectedNormalizedMagnitude(1.1) == 1.1)
        #expect(sut.clampProjectedNormalizedMagnitude(2) == 2)
        #expect(sut.clampProjectedNormalizedMagnitude(.infinity) == .infinity)
    }

    @Test
    func distanceSquaredTo2D() {
        let sut = Ray(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 0, y: 1)

        #expect(abs(sut.distanceSquared(to: point) - 0.5) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastStart() {
        let sut = Ray(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: -1, y: 0)

        #expect(abs(sut.distanceSquared(to: point) - 1.0) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastEnd() {
        let sut = Ray(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 1, y: 3)

        #expect(abs(sut.distanceSquared(to: point) - 2) <= 1e-15)
    }

    @Test
    func distanceSquaredTo3D() {
        let sut = Ray3(x: 0, y: 0, z: 0, dx: 1, dy: 1, dz: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)

        #expect(abs(sut.distanceSquared(to: point) - 0.6666666666666667) <= 1e-15)
    }
}
