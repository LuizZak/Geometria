import Testing

@testable import Geometria

struct AngleSweepTests {
    typealias Sut = AngleSweep<Double>

    @Test
    func isEquivalent_equal() {
        assertIsEquivalent(
            .init(start: .pi, sweep: .pi / 2),
            .init(start: .pi, sweep: .pi / 2)
        )
        assertIsEquivalent(
            .init(start: 0.0, sweep: .pi / 2),
            .init(start: 0.0, sweep: .pi / 2)
        )
        assertNotIsEquivalent(
            .init(start: .pi, sweep: .pi / 2),
            .init(start: .pi / 2, sweep: .pi / 2)
        )
    }

    @Test
    func isEquivalent_equivalentSweep() {
        assertIsEquivalent(
            .init(start: .pi / 2, sweep: .pi / 2),
            .init(start: .pi, sweep: -.pi / 2)
        )
        assertIsEquivalent(
            .init(start: -.pi / 2, sweep: .pi),
            .init(start: .pi / 2, sweep: -.pi)
        )
    }

    @Test
    func ratioOfAngle() {
        let sut = Sut(
            start: Angle.pi * 0.2,
            sweep: Angle.pi * 0.5
        )

        #expect(sut.ratioOfAngle(.zero) == -0.4)
        #expect(sut.ratioOfAngle(.pi * 0.2) == 0.0)
        #expect(sut.ratioOfAngle(.pi * 0.5) == 0.6)
        #expect(sut.ratioOfAngle(.pi * 0.7) == 1.0)
        #expect(sut.ratioOfAngle(.pi * 1.0) == 1.6)
    }

    @Test
    func ratioOfAngle_negativeSweep() {
        let sut = Sut(
            start: Angle.pi * 0.7,
            sweep: Angle.pi * -0.5
        )

        #expect(sut.ratioOfAngle(.zero) == 1.4)
        #expect(sut.ratioOfAngle(.pi * 0.2) == 1.0)
        #expect(sut.ratioOfAngle(.pi * 0.5) == 0.4)
        #expect(sut.ratioOfAngle(.pi * 0.7) == 0.0)
        #expect(abs(sut.ratioOfAngle(.pi * 1.0) - -0.6) <= 1e-14)
    }

    @Test
    func ratioOfAngle_stopsAtOrigin() {
        let sut = Sut(
            start: Angle.pi * 1.8,
            sweep: Angle.pi * 0.2
        )

        #expect(sut.ratioOfAngle(.pi * 1.7) == -0.5)
        #expect(sut.ratioOfAngle(.pi * 1.8) == 0.0)
        #expect(sut.ratioOfAngle(.zero) == 1.0)
        #expect(sut.ratioOfAngle(.pi * 0.4) == -7.0)
        #expect(sut.ratioOfAngle(.pi * 0.6) == -6.0)
    }

    @Test
    func ratioOfAngle_acrossOrigin() {
        let sut = Sut(
            start: Angle.pi * 1.8,
            sweep: Angle.pi * 0.4
        )

        #expect(sut.ratioOfAngle(.pi * 1.7) == -0.25)
        #expect(sut.ratioOfAngle(.pi * 1.8) == 0.0)
        #expect(sut.ratioOfAngle(.zero) == 0.5)
        #expect(sut.ratioOfAngle(.pi * 0.4) == -3.5)
        #expect(sut.ratioOfAngle(.pi * 0.6) == -3.0)
    }

    @Test
    func ratioOfAngle_fullCircle() {
        let sut = Sut(
            start: Angle.pi * 0.2,
            sweep: Angle.pi * 2.0
        )

        #expect(sut.ratioOfAngle(.pi * 1.7) == 0.85)
        #expect(sut.ratioOfAngle(.pi * 1.8) == 0.9)
        #expect(sut.ratioOfAngle(.zero) == 1.0)
        #expect(sut.ratioOfAngle(.pi * 0.4) == 0.2)
        #expect(sut.ratioOfAngle(.pi * 0.6) == 0.3)
    }

    @Test
    func clamped_fullCircle() {
        let sut = Sut(
            start: Angle.zero,
            sweep: Angle.pi * 2.0
        )

        #expect(sut.clamped(Angle.pi * -9.0) == Angle.pi * -9.0)
        #expect(sut.clamped(Angle.pi * -2.0) == Angle.pi * -2.0)
        #expect(sut.clamped(Angle.pi * -1.5) == Angle.pi * -1.5)
        #expect(sut.clamped(Angle.pi * -0.5) == Angle.pi * -0.5)
        #expect(sut.clamped(Angle.pi * -0.5) == Angle.pi * -0.5)
        #expect(sut.clamped(.zero) == .zero)
        #expect(sut.clamped(Angle.pi * 0.1) == Angle.pi * 0.1)
        #expect(sut.clamped(Angle.pi * 0.5) == Angle.pi * 0.5)
        #expect(sut.clamped(Angle.pi * 1.5) == Angle.pi * 1.5)
        #expect(sut.clamped(Angle.pi * 2.0) == Angle.pi * 2.0)
        #expect(sut.clamped(Angle.pi * 9.0) == Angle.pi * 9.0)
    }

    @Test
    func contains_fullCircle() {
        let sut = Sut(
            start: Angle.zero,
            sweep: Angle.pi * 2.0
        )

        #expect(sut.contains(Angle.pi * -9.0))
        #expect(sut.contains(Angle.pi * -2.0))
        #expect(sut.contains(Angle.pi * -1.5))
        #expect(sut.contains(Angle.pi * -0.5))
        #expect(sut.contains(Angle.pi * -0.5))
        #expect(sut.contains(.zero))
        #expect(sut.contains(Angle.pi * 0.1))
        #expect(sut.contains(Angle.pi * 0.5))
        #expect(sut.contains(Angle.pi * 1.5))
        #expect(sut.contains(Angle.pi * 2.0))
        #expect(sut.contains(Angle.pi * 9.0))
    }
}

// MARK: - Test internals

private func assertIsEquivalent(
    _ lhs: AngleSweep<Double>,
    _ rhs: AngleSweep<Double>,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    guard !lhs.isEquivalent(to: rhs) else {
        return
    }

    Issue.record("\(lhs) is not equivalent to \(rhs)", sourceLocation: sourceLocation)
}

private func assertNotIsEquivalent(
    _ lhs: AngleSweep<Double>,
    _ rhs: AngleSweep<Double>,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    guard lhs.isEquivalent(to: rhs) else {
        return
    }

    Issue.record("\(lhs) is equivalent to \(rhs)", sourceLocation: sourceLocation)
}
