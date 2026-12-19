import Foundation
import Testing
import Geometria
import TestCommons

struct DirectionalRayTests {
    typealias DirectionalRay = DirectionalRay2D
    typealias DirectionalRay3 = DirectionalRay3D

    @Test
    func codable() throws {
        let sut = DirectionalRay(start: .init(x: 1, y: 2),
                                 direction: .init(x: 3, y: 5))
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(DirectionalRay.self, from: data)

        #expect(sut == result)
    }

    @Test
    func equals() {
        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ) == DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ))
    }

    @Test
    func unequals() {
        #expect(DirectionalRay(
                start: .init(x: 999, y: 2),
                direction: .init(x: 3, y: 5)
            ) != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ))

        #expect(DirectionalRay(
                start: .init(x: 1, y: 999),
                direction: .init(x: 3, y: 5)
            ) != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ))

        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 999, y: 5)
            ) != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ))

        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 999)
            ) != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ))
    }

    @Test
    func hashable() {
        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        ).hashValue == DirectionalRay(
            start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        ).hashValue)

        #expect(DirectionalRay(
                start: .init(x: 999, y: 2),
                direction: .init(x: 3, y: 5)
            ).hashValue != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ).hashValue)

        #expect(DirectionalRay(
                start: .init(x: 1, y: 999),
                direction: .init(x: 3, y: 5)
            ).hashValue != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ).hashValue)

        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 999, y: 5)
            ).hashValue != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ).hashValue)

        #expect(DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 999)
            ).hashValue != DirectionalRay(
                start: .init(x: 1, y: 2),
                direction: .init(x: 3, y: 5)
            ).hashValue)
    }

    @Test
    func direction_asUnit() {
        #expect(DirectionalRay(
                start: .zero,
                direction: .init(x: 2, y: 3)
            ).direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
    }

    @Test
    func initWithLine() {
        let sut = DirectionalRay(Line2D(x1: 1, y1: 2, x2: 3, y2: 5))

        #expect(sut.start == .init(x: 1, y: 2))
        #expect(sut.direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
    }

    @Test
    func initWithLine_negativeDirection() {
        let sut = DirectionalRay(Line2D(x1: 1, y1: 1, x2: -1, y2: -1))

        #expect(sut.start == .init(x: 1, y: 1))
        #expect(sut.direction == .init(x: -0.7071067811865475, y: -0.7071067811865475))
    }

    @Test
    func initWithPoints() {
        let sut = DirectionalRay(a: .init(x: 1, y: 2), b: .init(x: 3, y: 5))

        #expect(sut.start == .init(x: 1, y: 2))
        #expect(sut.direction == .init(x: 0.5547001962252291, y: 0.8320502943378437))
    }

    @Test
    func initWithPoints_negativeDirection() {
        let sut = DirectionalRay(a: .init(x: 1, y: 1), b: .init(x: -1, y: -1))

        #expect(sut.start == .init(x: 1, y: 1))
        #expect(sut.direction == .init(x: -0.7071067811865475, y: -0.7071067811865475))
    }

    @Test
    func category() {
        let sut = DirectionalRay(a: .zero, b: .one)

        #expect(sut.category == .ray)
    }
}

// MARK: LineType Conformance

extension DirectionalRayTests {
    @Test
    func a() {
        let sut = DirectionalRay(
            start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        )

        #expect(sut.a == .init(x: 1, y: 2))
    }

    @Test
    func b() {
        let sut = DirectionalRay(
            start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        )

        #expect(sut.b == .init(x: 1.5144957554275265, y: 2.857492925712544))
    }
}

// MARK: VectorAdditive Conformance

extension DirectionalRayTests {
    @Test
    func asLine() {
        let sut = DirectionalRay(
            start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        )

        let result = sut.asLine

        #expect(result.a == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 1.5144957554275265, y: 2.857492925712544))
        #expect(result.angle == sut.angle)
    }

    @Test
    func asRay() {
        let sut = DirectionalRay(
            start: .init(x: 1, y: 2),
            direction: .init(x: 3, y: 5)
        )

        let result = sut.asRay

        #expect(result.start == .init(x: 1, y: 2))
        #expect(result.b == .init(x: 1.5144957554275265, y: 2.857492925712544))
        #expect(result.angle == sut.angle)
    }
}

// MARK: LineAdditive Conformance

extension DirectionalRayTests {
    @Test
    func offsetBy() {
        let sut = DirectionalRay(x1: 1, y1: 2, x2: 3, y2: 5)

        let result = sut.offsetBy(.init(x: 7, y: 11))

        #expect(result.lineSlope == sut.lineSlope)
        #expect(result.start == .init(x: 8, y: 13))
        #expect(result.direction == sut.direction)
    }
}

// MARK: LineMultiplicative Conformance

extension DirectionalRayTests {
    @Test
    func withPointsScaledBy() {
        let sut = DirectionalRay(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)

        let result = sut.withPointsScaledBy(factor)

        assertEqual(
            result.lineSlope,
            (sut.lineSlope * factor).normalized(),
            accuracy: 1e-16
        )
        #expect(result.start == .init(x: 7, y: 22))
        #expect(result.direction == .init(x: 0.3905498468561694, y: 0.9205817818752565))
    }

    @Test
    func withPointsScaledByAroundCenter() {
        let sut = DirectionalRay(x1: 1, y1: 2, x2: 3, y2: 5)
        let factor = Vector2D(x: 7, y: 11)
        let center = Vector2D(x: 5, y: 2)

        let result = sut.withPointsScaledBy(factor, around: center)

        assertEqual(
            result.lineSlope,
            (sut.lineSlope * factor).normalized(),
            accuracy: 1e-16
        )
        #expect(result.start == .init(x: -23, y: 2.0))
        #expect(result.direction == .init(x: 0.3905498468561694, y: 0.9205817818752565))
    }
}

// MARK: LineFloatingPoint Conformance

extension DirectionalRayTests {
    @Test
    func projectAsScalar2D() {
        let sut = DirectionalRay(x: 2, y: 1, dx: 3, dy: 2)
        let point = Vector2D(x: 2, y: 2)

        #expect(abs(sut.projectAsScalar(point) - 0.5547001962252291) <= 1e-12)
    }

    @Test
    func projectAsScalar2D_offBounds() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 0)
        let point = Vector2D(x: -2, y: 2)

        #expect(sut.projectAsScalar(point) == -2)
    }

    @Test
    func projectAsScalar2D_skewed() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 0, y: 2)

        #expect(abs(sut.projectAsScalar(point) - 1.4142135623730951) <= 1e-12)
    }

    @Test
    func projectAsScalar3D() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 3, dy: 0, dz: 0)
        let point = Vector3D(x: 1, y: 1, z: 0)

        #expect(abs(sut.projectAsScalar(point) - 1.0) <= 1e-12)
    }

    @Test
    func projectAsScalar3D_offBounds() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 0, dz: 0)
        let point = Vector3D(x: -3, y: 1, z: 0)

        #expect(sut.projectAsScalar(point) == -3)
    }

    @Test
    func projectAsScalar3D_skewed() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 1, dz: 1)
        let point = Vector3D(x: 0, y: 2, z: 0)

        #expect(abs(sut.projectAsScalar(point) - 1.1547005383792515) <= 1e-12)
    }

    @Test
    func projectUnclamped2D() {
        let sut = DirectionalRay(x: 2, y: 1, dx: 3, dy: 2)
        let point = Vector2D(x: 2, y: 2)

        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 2.4615384615384617, y: 1.3076923076923077),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped2D_parallel() {
        let sut = Line2D(x1: 0, y1: 0, x2: 3, y2: 0)
        let point = Vector2D(x: 1, y: 0)

        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 1, y: 0),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped2D_offBounds() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 0)
        let point = Vector2D(x: -2, y: 2)

        #expect(sut.projectUnclamped(point) == Vector2D(x: -2, y: 0))
    }

    @Test
    func projectUnclamped2D_skewed() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 0, y: 2)

        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 1, y: 1),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped2D_skewed_centered() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 0, y: 1)

        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 0.5, y: 0.5),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped3D_parallel() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 3, dy: 0, dz: 0)
        let point = Vector3D(x: 1, y: 0, z: 0)

        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 1, y: 0, z: 0),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped3D_offBounds() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 0, dz: 0)
        let point = Vector3D(x: -3, y: 1, z: 0)

        #expect(sut.projectUnclamped(point) == Vector3D(x: -3, y: 0, z: 0))
    }

    @Test
    func projectUnclamped3D_skewed() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 1, dz: 1)
        let point = Vector3D(x: 0, y: 2, z: 0)

        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 0.6666666666666666, y: 0.6666666666666666, z: 0.6666666666666666),
            accuracy: 1e-12
        )
    }

    @Test
    func projectUnclamped3D_skewed_centered() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 1, dz: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)

        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 0.6666666666666666, y: 0.6666666666666666, z: 0.6666666666666666),
            accuracy: 1e-12
        )
    }

    @Test
    func projectedMagnitude() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)

        let result = sut.projectedMagnitude(10)

        assertEqual(
            result,
            .init(x: 7.071067811865475, y: 7.071067811865475),
            accuracy: 1e-12
        )
    }

    @Test
    func containsProjectedNormalizedMagnitude() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 0)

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
        let sut = DirectionalRay(x1: 0, y1: 0, x2: 1, y2: 0)

        #expect(!sut.containsProjectedNormalizedMagnitude(.nan))
    }

    @Test
    func clampProjectedNormalizedMagnitude() {
        let sut = DirectionalRay(x1: 0, y1: 0, x2: 1, y2: 0)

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
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 0, y: 1)

        #expect(abs(sut.distanceSquared(to: point) - 0.5) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastStart() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: -1, y: 0)

        #expect(abs(sut.distanceSquared(to: point) - 1.0) <= 1e-15)
    }

    @Test
    func distanceSquaredTo2D_pastEnd() {
        let sut = DirectionalRay(x: 0, y: 0, dx: 1, dy: 1)
        let point = Vector2D(x: 1, y: 3)

        #expect(abs(sut.distanceSquared(to: point) - 2) <= 1e-15)
    }

    @Test
    func distanceSquaredTo3D() {
        let sut = DirectionalRay3(x: 0, y: 0, z: 0, dx: 1, dy: 1, dz: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)

        #expect(abs(sut.distanceSquared(to: point) - 0.6666666666666667) <= 1e-15)
    }
}
