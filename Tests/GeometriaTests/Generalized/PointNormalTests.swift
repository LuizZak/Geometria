import Testing
import Geometria
import TestCommons

struct PointNormalTests {
    typealias PointNormal = Geometria.PointNormal<Vector2D>

    @Test
    func description() {
        let sut = PointNormal(point: .init(x: 1, y: 2),
                              normal: .init(x: 3, y: 5))

        #expect(sut.description == "PointNormal(point: Vector2<Double>(x: 1.0, y: 2.0), normal: Vector2<Double>(x: 0.5144957554275265, y: 0.8574929257125441))")
    }

    @Test
    func testInit() {
        let sut = PointNormal(point: .init(x: 1, y: 2),
                              normal: .init(x: 3, y: 5))

        #expect(sut.point == .init(x: 1, y: 2))
        #expect(sut.normal == .init(x: 0.5144957554275265, y: 0.8574929257125441))
    }
}

// MARK: PlaneType Conformance

extension PointNormalTests {
    @Test
    func pointOnPlane() {
        let sut = PointNormal(point: .init(x: 1, y: 2), normal: .init(x: 3, y: 5))

        #expect(sut.pointOnPlane == .init(x: 1, y: 2))
    }

    @Test
    func asPlane() {
        let sut = PointNormal(point: .init(x: 1, y: 2),
                              normal: .init(x: 3, y: 5))

        let result = sut.asPlane

        #expect(result.point == .init(x: 1, y: 2))
        #expect(result.normal == .init(x: 0.5144957554275266, y: 0.8574929257125442))
    }

    @Test
    func initWithPlane() {
        let plane = PointNormalPlane<Vector3D>(point: .init(x: 1, y: 2, z: 3),
                                               normal: .init(x: 4, y: 5, z: 6))

        let result = Geometria.PointNormal(plane)

        #expect(result.point == .init(x: 1, y: 2, z: 3))
        #expect(result.normal == .init(x: 0.45584230583855184, y: 0.5698028822981899, z: 0.6837634587578277))
    }
}
