import Testing
import Geometria
import TestCommons

@testable import GeometriaClipping

struct LineSegment2SimplexTests {
    typealias Sut = LineSegment2Simplex<Vector2D>

    @Test
    func lengthSquared() {
        let sut = Sut(
            lineSegment: .init(
                start: .init(x: 0.0, y: 0.0),
                end: .init(x: 10.0, y: 10.0)
            ),
            startPeriod: 0.0,
            endPeriod: 1.0
        )

        #expect(sut.lengthSquared == 200.0)
    }
}
