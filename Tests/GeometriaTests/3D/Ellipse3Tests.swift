import Testing
import Geometria
import TestCommons

struct Ellipse3Tests {
    typealias Ellipse = Ellipse3D
    
    @Test
    func initWithRadiusXRadiusYRadiusZ() {
        let sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radiusX: 4, radiusY: 5, radiusZ: 6)
        
        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.center.z == 3)
        #expect(sut.radius.x == 4)
        #expect(sut.radius.y == 5)
        #expect(sut.radius.z == 6)
    }
    
    @Test
    func radiusX() {
        let sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        #expect(sut.radiusX == 4)
    }
    
    @Test
    func radiusX_set() {
        var sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        sut.radiusX = 7
        
        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.center.z == 3)
        #expect(sut.radius.x == 7)
        #expect(sut.radius.y == 5)
        #expect(sut.radius.z == 6)
    }
    
    @Test
    func radiusY() {
        let sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        #expect(sut.radiusY == 5)
    }
    
    @Test
    func radiusY_set() {
        var sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        sut.radiusY = 7
        
        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.center.z == 3)
        #expect(sut.radius.x == 4)
        #expect(sut.radius.y == 7)
        #expect(sut.radius.z == 6)
    }
    
    @Test
    func radiusZ() {
        let sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        #expect(sut.radiusZ == 6)
    }
    
    @Test
    func radiusZ_set() {
        var sut = Ellipse(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 4, y: 5, z: 6))
        
        sut.radiusZ = 7
        
        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.center.z == 3)
        #expect(sut.radius.x == 4)
        #expect(sut.radius.y == 5)
        #expect(sut.radius.z == 7)
    }
}

// MARK: Scalar: Real Conformance

extension Ellipse3Tests {
    @Test
    func containsXY() {
        let sut = Ellipse(center: .one, radius: .init(x: 1, y: 2, z: 3))
        
        #expect(sut.contains(x: 1, y: 1, z: 1))
        #expect(sut.contains(x: 0, y: 1, z: 1))
        #expect(sut.contains(x: 2, y: 1, z: 1))
        #expect(!sut.contains(x: 0, y: 0, z: 1))
        #expect(!sut.contains(x: 2, y: 2, z: 1))
    }
}

// MARK: SphereProjectiveSpace Conformance

extension Ellipse3Tests {
    @Test
    func attemptProject() throws {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let point = Vector3D(x: 10, y: 10, z: 10)
        
        let coord = try #require(sut.attemptProjection(point))
        
        #expect(coord.azimuth == 0.7853981633974483)
        #expect(coord.elevation == 0.6154797086703873)
    }
    
    @Test
    func attemptProject_returnsNilForCenterPoint() throws {
        let sut = Ellipse3D(center: .init(x: 1, y: 2, z: 3), radius: .init(x: 5, y: 7, z: 9))
        
        #expect(sut.attemptProjection(.init(x: 1, y: 2, z: 3)) == nil)
    }
    
    @Test
    func projectOut() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: 0.7853981633974483, elevation: 0.6154797086703873)
        
        let vector = sut.projectOut(coord)
        
        #expect(vector == .init(x: 2.886751345948129, y: 4.04145188432738, z: 5.196152422706632))
    }
    
    @Test
    func projectOut_originCoord() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: 0.0, elevation: 0.0)
        
        let vector = sut.projectOut(coord)
        
        #expect(vector == .init(x: 5, y: 0, z: 0))
    }
    
    @Test
    func projectOut_yPositive() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: Double.pi / 2, elevation: 0.0)
        
        let vector = sut.projectOut(coord)
        
        assertEqual(
            vector,
            .init(x: 0, y: 7, z: 0),
            accuracy: 1e-15
        )
    }
    
    @Test
    func projectOut_xNegative() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: Double.pi, elevation: 0.0)
        
        let vector = sut.projectOut(coord)
        
        assertEqual(
            vector,
            .init(x: -5, y: 0, z: 0),
            accuracy: 1e-14
        )
    }
    
    @Test
    func projectOut_yNegative() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: -Double.pi / 2, elevation: 0.0)
        
        let vector = sut.projectOut(coord)
        
        assertEqual(
            vector,
            .init(x: 0, y: -7, z: 0),
            accuracy: 1e-15
        )
    }
    
    @Test
    func projectOut_zPositive() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: 0.0, elevation: Double.pi / 2)
        
        let vector = sut.projectOut(coord)
        
        assertEqual(
            vector,
            .init(x: 0, y: 0, z: 9),
            accuracy: 1e-15
        )
    }
    
    @Test
    func projectOut_zNegative() {
        let sut = Ellipse3D(center: .zero, radius: .init(x: 5, y: 7, z: 9))
        let coord = SphereCoordinates(azimuth: 0.0, elevation: -Double.pi / 2)
        
        let vector = sut.projectOut(coord)
        
        assertEqual(
            vector,
            .init(x: 0, y: 0, z: -9),
            accuracy: 1e-15
        )
    }
}
