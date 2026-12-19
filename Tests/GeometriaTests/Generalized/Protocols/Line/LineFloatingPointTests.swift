import Testing
import Geometria
import TestCommons

struct LineFloatingPointTests {
    typealias Line = Line2D
    typealias Line3 = Line3D
    
    // MARK: VectorFloatingPoint Conformance
    
    @Test
    func projectAsScalar2D() {
        let sut = Line(x1: 2, y1: 1, x2: 3, y2: 2)
        let point = Vector2D(x: 2, y: 2)
        
        #expect(abs(sut.projectAsScalar(point) - 0.5) <= 1e-12)
    }
    
    @Test
    func projectAsScalar2D_offBounds() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 0)
        let point = Vector2D(x: -2, y: 2)
        
        #expect(sut.projectAsScalar(point) == -2)
    }
    
    @Test
    func projectAsScalar2D_skewed() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 2)
        
        #expect(abs(sut.projectAsScalar(point) - 1) <= 1e-12)
    }
    
    @Test
    func projectAsScalar3D() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 3, y2: 0, z2: 0)
        let point = Vector3D(x: 1, y: 1, z: 0)
        
        #expect(abs(sut.projectAsScalar(point) - 0.3333333333333333) <= 1e-12)
    }
    
    @Test
    func projectAsScalar3D_offBounds() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 0, z2: 0)
        let point = Vector3D(x: -3, y: 1, z: 0)
        
        #expect(sut.projectAsScalar(point) == -3)
    }
    
    @Test
    func projectAsScalar3D_skewed() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 0, y: 2, z: 0)
        
        #expect(abs(sut.projectAsScalar(point) - 0.6666666666666666) <= 1e-12)
    }
    
    @Test
    func projectUnclamped2D() {
        let sut = Line(x1: 2, y1: 1, x2: 3, y2: 2)
        let point = Vector2D(x: 2, y: 2)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 2.5, y: 1.5),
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
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 0)
        let point = Vector2D(x: -2, y: 2)
        
        #expect(sut.projectUnclamped(point) == Vector2D(x: -2, y: 0))
    }
    
    @Test
    func projectUnclamped2D_skewed() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 2)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 1, y: 1),
            accuracy: 1e-12
        )
    }
    
    @Test
    func projectUnclamped2D_skewed_centered() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 1)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector2D(x: 0.5, y: 0.5),
            accuracy: 1e-12
        )
    }
    
    @Test
    func projectUnclamped3D_parallel() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 3, y2: 0, z2: 0)
        let point = Vector3D(x: 1, y: 0, z: 0)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 1, y: 0, z: 0),
            accuracy: 1e-12
        )
    }
    
    @Test
    func projectUnclamped3D_offBounds() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 0, z2: 0)
        let point = Vector3D(x: -3, y: 1, z: 0)
        
        #expect(sut.projectUnclamped(point) == Vector3D(x: -3, y: 0, z: 0))
    }
    
    @Test
    func projectUnclamped3D_skewed() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 0, y: 2, z: 0)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 0.6666666666666666, y: 0.6666666666666666, z: 0.6666666666666666),
            accuracy: 1e-12
        )
    }
    
    @Test
    func projectUnclamped3D_skewed_centered() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)
        
        assertEqual(
            sut.projectUnclamped(point),
            Vector3D(x: 0.6666666666666666, y: 0.6666666666666666, z: 0.6666666666666666),
            accuracy: 1e-12
        )
    }

    @Test
    func projectedMagnitude() {
        let sut = Line(x1: 2, y1: 1, x2: 3, y2: 2)

        assertEqual(
            sut.projectedMagnitude(10),
            Vector2D(x: 9.071067811865476, y: 8.071067811865476),
            accuracy: 1e-12
        )
    }

    @Test
    func projectedNormalizedMagnitude() {
        let sut = Line(x1: 2, y1: 1, x2: 3, y2: 2)

        assertEqual(
            sut.projectedNormalizedMagnitude(0.5),
            Vector2D(x: 2.5, y: 1.5),
            accuracy: 1e-12
        )
    }
    
    @Test
    func distanceTo2D() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 1)
        
        #expect(abs(sut.distance(to: point) - 0.7071067811865476) <= 1e-15)
    }
    
    @Test
    func distanceTo2D_pastStart() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: -1, y: 0)
        
        #expect(abs(sut.distance(to: point) - 0.7071067811865476) <= 1e-15)
    }
    
    @Test
    func distanceTo2D_pastEnd() {
        let sut = Line(x1: 0, y1: 0, x2: 1, y2: 1)
        let point = Vector2D(x: 0, y: 2)
        
        #expect(abs(sut.distance(to: point) - 1.4142135623730951) <= 1e-15)
    }
    
    @Test
    func distanceTo3D() {
        let sut = Line3(x1: 0, y1: 0, z1: 0, x2: 1, y2: 1, z2: 1)
        let point = Vector3D(x: 1, y: 1, z: 0)
        
        #expect(abs(sut.distance(to: point) - 0.816496580927726) <= 1e-15)
    }
    
    @Test
    func signedDistance_line() {
        let sut = Line3(
            x1:  1, y1: 2, z1: 3,
            x2: 10, y2: 2, z2: 3
        )
        
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 2, z: 3)) == 0.0)
        #expect(sut.signedDistance(to: Vector3D(x: -5, y: 0, z: 0)) == 3.605551275463989)
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 0, z: 0)) == 3.605551275463989)
        #expect(sut.signedDistance(to: Vector3D(x: 15, y: 0, z: 0)) == 3.605551275463989)
    }
    
    @Test
    func signedDistance_ray() {
        let sut = Ray3D(
            x1: 1, y1: 2, z1: 3,
            x2: 2, y2: 2, z2: 3
        )
        
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 2, z: 3)) == 0.0)
        #expect(sut.signedDistance(to: Vector3D(x: -5, y: 0, z: 0)) == 7.0)
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 0, z: 0)) == 3.605551275463989)
        #expect(sut.signedDistance(to: Vector3D(x: 15, y: 0, z: 0)) == 3.605551275463989)
    }
    
    @Test
    func signedDistance_directionalRay() {
        let sut = DirectionalRay3D(
            x1: 1, y1: 2, z1: 3,
            x2: 2, y2: 2, z2: 3
        )
        
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 2, z: 3)) == 0.0)
        #expect(sut.signedDistance(to: Vector3D(x: -5, y: 0, z: 0)) == 7.0)
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 0, z: 0)) == 3.605551275463989)
        #expect(sut.signedDistance(to: Vector3D(x: 15, y: 0, z: 0)) == 3.605551275463989)
    }
    
    @Test
    func signedDistance_lineSegment() {
        let sut = LineSegment3D(
            x1:  1, y1: 2, z1: 3,
            x2: 10, y2: 2, z2: 3
        )
        
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 2, z: 3)) == 0.0)
        #expect(sut.signedDistance(to: Vector3D(x: -5, y: 0, z: 0)) == 7.0)
        #expect(sut.signedDistance(to: Vector3D(x:  5, y: 0, z: 0)) == 3.605551275463989)
        #expect(sut.signedDistance(to: Vector3D(x: 15, y: 0, z: 0)) == 6.164414002968976)
    }
}
