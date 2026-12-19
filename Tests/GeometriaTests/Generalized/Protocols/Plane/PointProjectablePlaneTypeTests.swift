import Testing
import Geometria
import TestCommons

struct PointProjectablePlaneTypeTests {
    typealias Vector = Vector3D
    typealias Plane = PointNormalPlane<Vector>
    
    @Test
    func signedDistanceTo_parallelAxisPlane() {
        let sut = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 0, y: 0, z: 1)
        )
        let point = Vector(x: 1, y: 2, z: 10)
        
        let result = sut.signedDistance(to: point)
        
        #expect(result == 7)
    }
    
    @Test
    func signedDistanceTo_parallelAxisPlane_negativeDistance() {
        let sut = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: 0, y: 0, z: 1)
        )
        let point = Vector(x: 1, y: 2, z: -4)
        
        let result = sut.signedDistance(to: point)
        
        #expect(result == -7)
    }
    
    @Test
    func signedDistanceTo_tiltedAxisPlane() {
        let sut = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: -1, y: 0, z: 1)
        )
        let point = Vector(x: 1, y: 2, z: 10)
        
        let result = sut.signedDistance(to: point)
        
        #expect(result == 4.949747468305832)
    }
    
    @Test
    func signedDistanceTo_tiltedAxisPlane_negativeDistance() {
        let sut = Plane(
            point: .init(x: 1, y: 2, z: 3),
            normal: .init(x: -1, y: 0, z: 1)
        )
        let point = Vector(x: 1, y: 2, z: -4)
        
        let result = sut.signedDistance(to: point)
        
        #expect(result == -4.949747468305832)
    }
    
    @Test
    func signedDistanceTo_diagonalPlane() {
        let sut = Plane(
            point: .init(x: 0, y: 0, z: 0),
            normal: .init(x: 1, y: 0, z: 1)
        )
        let point = Vector(x: 10, y: 0, z: 10)
        
        let result = sut.signedDistance(to: point)
        
        #expect(result == 14.14213562373095)
    }
    
    @Test
    func projectVector() {
        let sut = Plane(
            point: .init(x: 0, y: 0, z: 0),
            normal: .init(x: 1, y: 0, z: 1)
        )
        let point = Vector(x: 2, y: 3, z: 10)
        
        let result = sut.project(point)
        
        assertEqual(
            result,
            .init(x: -3.999999999999999, y: 3.0, z: 4.000000000000001),
            accuracy: 1e-15
        )
    }
}
