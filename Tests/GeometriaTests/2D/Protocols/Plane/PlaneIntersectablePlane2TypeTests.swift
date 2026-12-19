import Testing

@testable import Geometria
import TestCommons

struct PlaneIntersectablePlane2TypeTests {
    typealias Vector = Vector2D
    typealias Plane = PointNormalPlane2<Vector>

    @Test
    func intersectionWithPlane_orthogonalPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2),
            normal: .unitX
        )
        let plane2 = Plane(
            point: .init(x: 5, y: 7),
            normal: .unitY
        )

        let result = try #require(plane1.intersection(with: plane2))

        #expect(result == Vector(x: 1, y: 7))
    }

    @Test
    func intersectionWithPlane_parallelPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2),
            normal: .unitX
        )
        let plane2 = Plane(
            point: .init(x: 5, y: 7),
            normal: .unitX
        )

        #expect(plane1.intersection(with: plane2) == nil)
    }

    @Test
    func intersectionWithPlane_coplanarPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2),
            normal: .unitX
        )
        let plane2 = Plane(
            point: .init(x: 1, y: 5),
            normal: .unitX
        )

        #expect(plane1.intersection(with: plane2) == nil)
    }
}
