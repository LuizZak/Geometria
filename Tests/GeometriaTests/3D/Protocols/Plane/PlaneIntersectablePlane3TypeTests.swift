import Testing

@testable import Geometria
import TestCommons

struct PlaneIntersectablePlane3TypeTests {
    typealias Vector = Vector3D
    typealias Plane = PointNormalPlane3<Vector>

    @Test
    func intersectionWithPlane_orthogonalPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .unitZ
        )
        let plane2 = Plane(
            point: .init(x: 5, y: 7, z: 11),
            normal: .unitX
        )

        let result = try #require(plane1.intersection(with: plane2))

        #expect(result.a == Vector(x: 5, y: 2, z: 3))
        #expect(result.b == Vector(x: 5, y: 3, z: 3))
    }

    @Test
    func intersectionWithPlane_parallelPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .unitZ
        )
        let plane2 = Plane(
            point: .init(x: 5, y: 7, z: 11),
            normal: .unitZ
        )

        #expect(plane1.intersection(with: plane2) == nil)
    }

    @Test
    func intersectionWithPlane_coplanarPlanes() throws {
        let plane1 = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .unitZ
        )
        let plane2 = Plane(
            point: .init(x: 5, y: 7, z: 3),
            normal: .unitZ
        )

        #expect(plane1.intersection(with: plane2) == nil)
    }
}
