import Testing
import Geometria
import TestCommons

struct Triangle_CoordinatesTests {
    typealias Triangle = Triangle3D
    typealias Coordinates = Triangle.Coordinates
    
    @Test
    func projectToWorld_aPoint() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 10, y: 10, z: 10),
            c: .init(x: 10, y: 0, z: 10)
        )
        let coordinates = Coordinates(
            wa: 1.0,
            wb: 0.0,
            wc: 0.0
        )
        
        let result = sut.projectToWorld(coordinates)
        
        #expect(result.x == 0.0)
        #expect(result.y == 0.0)
        #expect(result.z == 0.0)
    }
    
    @Test
    func projectToWorld_bPoint() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 10, y: 10, z: 10),
            c: .init(x: 10, y: 0, z: 10)
        )
        let coordinates = Coordinates(
            wa: 0.0,
            wb: 1.0,
            wc: 0.0
        )
        
        let result = sut.projectToWorld(coordinates)
        
        #expect(result.x == 10.0)
        #expect(result.y == 10.0)
        #expect(result.z == 10.0)
    }
    
    @Test
    func projectToWorld_cPoint() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 10, y: 10, z: 10),
            c: .init(x: 10, y: 0, z: 10)
        )
        let coordinates = Coordinates(
            wa: 0.0,
            wb: 0.0,
            wc: 1.0
        )
        
        let result = sut.projectToWorld(coordinates)
        
        #expect(result.x == 10.0)
        #expect(result.y == 0.0)
        #expect(result.z == 10.0)
    }
    
    @Test
    func projectToWorld_center() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 10, y: 10, z: 10),
            c: .init(x: 10, y: 0, z: 10)
        )
        let coordinates = Coordinates(
            wa: 1.0 / 3.0,
            wb: 1.0 / 3.0,
            wc: 1.0 / 3.0
        )
        
        let result = sut.projectToWorld(coordinates)
        
        #expect(result.x == 6.666666666666666)
        #expect(result.y == 3.333333333333333)
        #expect(result.z == 6.666666666666666)
    }
    
    @Test
    func projectToWorld_extrapolated() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 10, y: 10, z: 10),
            c: .init(x: 10, y: 0, z: 10)
        )
        let coordinates = Coordinates(
            wa: 0.0,
            wb: 2.0,
            wc: 0.0
        )
        
        let result = sut.projectToWorld(coordinates)
        
        #expect(result.x == 20.0)
        #expect(result.y == 20.0)
        #expect(result.z == 20.0)
    }
}
