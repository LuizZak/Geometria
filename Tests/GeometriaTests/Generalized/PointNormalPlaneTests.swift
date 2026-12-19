import Testing
import Geometria
import TestCommons

struct PointNormalPlaneTests {
    typealias Vector = Vector3D
    typealias Plane = PointNormalPlane3<Vector>

    @Test
    func equatable() {
        #expect(Plane(point: .unitZ, normal: .unitY) == Plane(point: .unitZ, normal: .unitY))
        #expect(Plane(point: .unitZ, normal: .unitY) != Plane(point: .unitX, normal: .unitY))
        #expect(Plane(point: .unitZ, normal: .unitY) != Plane(point: .unitX, normal: .unitX))
    }

    @Test
    func hashable() {
        #expect(Plane(point: .unitZ, normal: .unitY).hashValue == Plane(point: .unitZ, normal: .unitY).hashValue)
        #expect(Plane(point: .unitZ, normal: .unitY).hashValue != Plane(point: .unitX, normal: .unitY).hashValue)
        #expect(Plane(point: .unitZ, normal: .unitY).hashValue != Plane(point: .unitX, normal: .unitX).hashValue)
    }

    @Test
    func description() {
        let sut = Plane(point: .init(x: 1, y: 2, z: 3),
                        normal: .init(x: 0, y: 0, z: 1))

        #expect(sut.description == "PointNormalPlane(point: Vector3<Double>(x: 1.0, y: 2.0, z: 3.0), normal: Vector3<Double>(x: 0.0, y: 0.0, z: 1.0))")
    }

    @Test
    func normal_normalizesAssignedValues_onInit() {
        let sut = Plane(point: .init(x: 0, y: 0, z: 0),
                        normal: .init(x: 1, y: 1, z: 1))

        #expect(sut.normal == Vector3(x: 0.5773502691896258, y: 0.5773502691896258, z: 0.5773502691896258))
    }

    @Test
    func normal_normalizesAssignedValues_onAssign() {
        var sut = Plane(point: .init(x: 0, y: 0, z: 0),
                        normal: .init(x: 1, y: 0, z: 0))

        sut.normal = .init(x: 1, y: 1, z: 1)

        #expect(sut.normal == Vector3(x: 0.5773502691896258, y: 0.5773502691896258, z: 0.5773502691896258))
    }

    @Test
    func asPointNormal() {
        let sut = Plane(point: .init(x: 1, y: 2, z: 3),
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
}
