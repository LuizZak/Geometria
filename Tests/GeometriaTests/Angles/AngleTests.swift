import Foundation
import Testing

@testable import Geometria

class AngleTests {
    typealias Sut = Angle<Double>

    private var _failureCount: Int = 0

    @Test
    func isEquivalentTo() {
        #expect(
            Sut(radians: .pi).isEquivalent(
                to: Sut(radians: .pi)
            )
        )
    }

    @Test
    func isEquivalent_afterNormalization() {
        #expect(
            Sut(radians: .pi * 2).isEquivalent(
                to: Sut(radians: 0.0)
            )
        )
        #expect(
            Sut(radians: .pi * 2).isEquivalent(
                to: Sut(radians: .pi * 2)
            )
        )
        #expect(
            Sut(radians: 0.0).isEquivalent(
                to: Sut(radians: .pi * 2)
            )
        )
        #expect(
            Sut(radians: .pi).isEquivalent(
                to: Sut(radians: .pi * 3)
            )
        )
        #expect(
            Sut(radians: -.pi / 2).isEquivalent(
                to: Sut(radians: .pi * 3 / 2)
            )
        )
    }

    @Test
    func normalizeRadians() {
        let twopi: Double = 2 * .pi

        for a: Double in stride(from: -15.0, through: 15.0, by: 0.1) {
            for b: Double in stride(from: -15.0, through: 15.0, by: 0.2) {
                let c = Sut(radians: a).normalized(from: b)

                assertLessThanOrEqual(b, c)
                assertLessThanOrEqual(c, b + twopi)

                let twoK = rint((a - c) / .pi)
                assertEqual(c, a - twoK * .pi, accuracy: 1e-14)
            }
        }
    }

    @Test
    func normalizeAroundZero() {
        let value: Double = 5 * .pi / 4
        let expected: Double = .pi * (1 / 4 - 1)
        let actual: Double = Sut(radians: value).normalized(from: -.pi) //Angle.Rad.WITHIN_MINUS_PI_AND_PI.applyAsDouble(value)
        let tol: Double = expected.ulp

        assertEqual(expected, actual, accuracy: tol)
    }

    @Test
    func normalizeVeryCloseToBounds() {
        let nZero = { (a: Double) -> Double in
            Sut(radians: a).normalized(from: -.pi)
        }
        let nPi = { (a: Double) -> Double in
            Sut(radians: a).normalized(from: 0)
        }

        // arrange
        let pi = Double.pi
        let small = (pi * 2).ulp
        let tiny: Double = 5e-17 // pi + tiny = pi (the value is too small to add to pi)

        // act/assert
        assertEqual((.pi * 2) - small, nPi(-small))
        assertEqual(small, nPi(small))

        assertEqual(pi - small, nZero(-pi - small))
        assertEqual(-pi + small, nZero(pi + small))

        assertEqual(0, nPi(-tiny))
        assertEqual(tiny, nPi(tiny))

        assertEqual(-pi, nZero(-pi - tiny))
        assertEqual(-pi, nZero(pi + tiny))
    }

    @Test
    func normalizeRetainsInputPrecision() {
        let nZero = { (a: Double) -> Double in
            Sut(radians: a).normalized(from: -.pi)
        }
        let nPi = { (a: Double) -> Double in
            Sut(radians: a).normalized(from: 0)
        }

        let aboveZero: Double = (0.0).nextUp
        let belowZero: Double = (0.0).nextDown

        assertEqual(aboveZero, nZero(aboveZero))
        assertEqual(aboveZero, nPi(aboveZero))

        assertEqual(belowZero, nZero(belowZero))
        assertEqual(0, nPi(belowZero))
    }

    @Test
    func relativeAngles_unequal() {
        let angle1 = Sut(radians: .pi * 0.3)
        let angle2 = Sut(radians: .pi * 0.6)

        let (low, high) = angle1.relativeAngles(to: angle2)

        assertEqual(low.radians, .pi * 0.3)
        assertEqual(high.radians, -.pi * 1.7)
    }

    @Test
    func relativeAngles_unequal_greaterAngle1() {
        let angle1 = Sut(radians: .pi * 0.6)
        let angle2 = Sut(radians: .pi * 0.3)

        let (low, high) = angle1.relativeAngles(to: angle2)

        assertEqual(low.radians, -.pi * 0.3)
        assertEqual(high.radians, .pi * 1.7)
    }

    @Test
    func relativeAngles_equal() {
        let angle1 = Sut(radians: .pi * 0.3)
        let angle2 = Sut(radians: .pi * 0.3)

        let (low, high) = angle1.relativeAngles(to: angle2)

        assertEqual(low.radians, 0.0)
        assertEqual(high.radians, -.pi * 2)
    }

    @Test
    func relativeAngles_nonNormalized() {
        let angle1 = Sut(radians: -.pi * 20.3)
        let angle2 = Sut(radians: .pi * 6.3)

        let (low, high) = angle1.relativeAngles(to: angle2)

        assertEqual(low.radians, 1.8849555921538723)
        assertEqual(high.radians, -4.398229715025714)
    }

    @Test
    func cos() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.cos, 0.7071067811865476)
    }

    @Test
    func sin() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.sin, 0.7071067811865475)
    }

    @Test
    func tan() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.tan, 0.9999999999999999)
    }

    @Test
    func acos() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.acos, 0.6674572160283838)
    }

    @Test
    func asin() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.asin, 0.9033391107665127)
    }

    @Test
    func atan() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.atan, 0.6657737500283538)
    }

    @Test
    func cosh() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.cosh, 1.3246090892520057)
    }

    @Test
    func sinh() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.sinh, 0.8686709614860095)
    }

    @Test
    func tanh() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.tanh, 0.6557942026326724)
    }

    @Test
    func acosh() {
        let sut = Sut(radians: .pi / 2.0)

        assertEqual(sut.acosh, 1.0232274785475506)
    }

    @Test
    func asinh() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.asinh, 0.7212254887267797, accuracy: 1e-10)
    }

    @Test
    func atanh() {
        let sut = Sut(radians: .pi / 4.0)

        assertEqual(sut.atanh, 1.0593061708232432)
    }

    // MARK: - Test internals

    private func assertLessThanOrEqual<T: Comparable>(
        _ lhs: T,
        _ rhs: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        guard _failureCount < 10 else { return }
        if lhs <= rhs { return }

        #expect(lhs < rhs, sourceLocation: sourceLocation)
        _failureCount += 1
    }

    private func assertEqual<T: FloatingPoint>(
        _ lhs: T,
        _ rhs: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        guard _failureCount < 10 else { return }
        if lhs == rhs { return }

        Issue.record("\(lhs) != \(rhs)", sourceLocation: sourceLocation)
        _failureCount += 1
    }

    private func assertEqual<T: FloatingPoint>(
        _ lhs: T,
        _ rhs: T,
        accuracy: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        guard _failureCount < 10 else { return }
        if rhs.isApproximatelyEqual(to: rhs, absoluteTolerance: accuracy) { return }

        Issue.record("\(lhs) != \(rhs) +/- \(accuracy)", sourceLocation: sourceLocation)
        _failureCount += 1
    }
}
