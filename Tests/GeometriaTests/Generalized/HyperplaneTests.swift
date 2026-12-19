import Testing

@testable import Geometria
import TestCommons

struct HyperplaneTests {
    typealias Vector = Vector3D
    typealias Hyperplane = Hyperplane3<Vector>

    @Test
    func equatable() {
        #expect(Hyperplane(point: .unitZ, normal: .unitY) == Hyperplane(point: .unitZ, normal: .unitY))
        #expect(Hyperplane(point: .unitZ, normal: .unitY) != Hyperplane(point: .unitX, normal: .unitY))
        #expect(Hyperplane(point: .unitZ, normal: .unitY) != Hyperplane(point: .unitX, normal: .unitX))
    }

    @Test
    func hashable() {
        #expect(Hyperplane(point: .unitZ, normal: .unitY).hashValue == Hyperplane(point: .unitZ, normal: .unitY).hashValue)
        #expect(Hyperplane(point: .unitZ, normal: .unitY).hashValue != Hyperplane(point: .unitX, normal: .unitY).hashValue)
        #expect(Hyperplane(point: .unitZ, normal: .unitY).hashValue != Hyperplane(point: .unitX, normal: .unitX).hashValue)
    }

    @Test
    func description() {
        let sut = Hyperplane(point: .init(x: 1, y: 2, z: 3),
                        normal: .init(x: 0, y: 0, z: 1))

        #expect(sut.description == "Hyperplane(point: Vector3<Double>(x: 1.0, y: 2.0, z: 3.0), normal: Vector3<Double>(x: 0.0, y: 0.0, z: 1.0))")
    }

    @Test
    func normal_normalizesAssignedValues_onInit() {
        let sut = Hyperplane(point: .init(x: 0, y: 0, z: 0),
                        normal: .init(x: 1, y: 1, z: 1))

        #expect(sut.normal == Vector3(x: 0.5773502691896258, y: 0.5773502691896258, z: 0.5773502691896258))
    }

    @Test
    func normal_normalizesAssignedValues_onAssign() {
        var sut = Hyperplane(point: .init(x: 0, y: 0, z: 0),
                        normal: .init(x: 1, y: 0, z: 0))

        sut.normal = .init(x: 1, y: 1, z: 1)

        #expect(sut.normal == Vector3(x: 0.5773502691896258, y: 0.5773502691896258, z: 0.5773502691896258))
    }

    @Test
    func asPointNormal() {
        let sut = Hyperplane(point: .init(x: 1, y: 2, z: 3),
                        normal: .init(x: 4, y: 5, z: 7))

        let result = sut.asPointNormal

        #expect(result.point == .init(x: 1, y: 2, z: 3))
        #expect(result.normal == .init(x: 0.4216370213557839, y: 0.5270462766947299, z: 0.7378647873726218))
    }

    @Test
    func initWithPlane() {
        let plane = PointNormal<Vector3D>(point: .init(x: 1, y: 2, z: 3),
                                          normal: .init(x: 4, y: 5, z: 6))

        let result = PointNormalPlane(plane)

        #expect(result.point == .init(x: 1, y: 2, z: 3))
        #expect(result.normal == .init(x: 0.45584230583855184,
                  y: 0.5698028822981899,
                  z: 0.6837634587578277))
    }

    @Test
    func intersectionWithLine_lineSegment_exit() {
        let sut = Hyperplane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 1, y: 0, z: 0)
        )
        let line = LineSegment3D(
            x1: 0, y1: 0, z1: 3,
            x2: 2, y2: 0, z2: 3
        )

        let result = sut.intersection(with: line)

        #expect(result == .exit(.init(
                normalizedMagnitude: 0.5,
                point: .init(x: 1, y: 0, z: 3),
                normal: .init(x: -1, y: 0, z: 0)
            )))
    }

    @Test
    func intersectionWithLine_lineSegment_enter() {
        let sut = Hyperplane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 1, y: 0, z: 0)
        )
        let line = LineSegment3D(
            x1: 2, y1: 0, z1: 3,
            x2: 0, y2: 0, z2: 3
        )

        let result = sut.intersection(with: line)

        #expect(result == .enter(.init(
                normalizedMagnitude: 0.5,
                point: .init(x: 1, y: 0, z: 3),
                normal: .init(x: 1, y: 0, z: 0)
            )))
    }

    @Test
    func intersectionWithLine_lineSegment_noIntersection_contained() {
        let sut = Hyperplane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 1, y: 0, z: 0)
        )
        let line = LineSegment3D(
            x1: -1, y1: 0, z1: 3,
            x2: 0, y2: 0, z2: 3
        )

        let result = sut.intersection(with: line)

        #expect(result == .contained)
    }

    @Test
    func intersectionWithLine_lineSegment_noIntersection_notContained() {
        let sut = Hyperplane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 1, y: 0, z: 0)
        )
        let line = LineSegment3D(
            x1: 2, y1: 0, z1: 3,
            x2: 3, y2: 0, z2: 3
        )

        let result = sut.intersection(with: line)

        #expect(result == .noIntersection)
    }

    @Test
    func intersectionWithLine_ray_noIntersection_contained() {
        let sut = Hyperplane(
            point: .init(x: 2, y: 3, z: 5),
            normal: .init(x: 1, y: 0, z: 0)
        )
        let line = Ray3D(
            x1: 1, y1: 0, z1: 3,
            x2: 0, y2: 1, z2: 3
        )

        let result = sut.intersection(with: line)

        #expect(result == .contained)
    }

    @Test
    func contains() {
        let sut = Hyperplane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 1, y: 0, z: 0)
        )

        #expect(sut.contains(x: 0, y: 2, z: 3))
        #expect(sut.contains(x: 1, y: 2, z: 3))
        #expect(!sut.contains(x: 2, y: 2, z: 3))
    }
}
