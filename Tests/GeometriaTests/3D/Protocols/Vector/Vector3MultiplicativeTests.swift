import Testing
import Geometria
import TestCommons

struct Vector3MultiplicativeTests {
    typealias Vector = Vector3D
    
    @Test
    func unitX() {
        #expect(Vector.unitX == .init(x: 1, y: 0, z: 0))
    }
    
    @Test
    func unitY() {
        #expect(Vector.unitY == .init(x: 0, y: 1, z: 0))
    }
    
    @Test
    func unitZ() {
        #expect(Vector.unitZ == .init(x: 0, y: 0, z: 1))
    }
    
    @Test
    func cross() {
        let v1 = Vector(x: 1, y: 2, z: 3)
        let v2 = Vector(x: 7, y: 11, z: 13)
        
        let result = v1.cross(v2)
        
        #expect(result.x == -7.0)
        #expect(result.y == 8.0)
        #expect(result.z == -3.0)
    }
    
    @Test
    func cross_oppositeVectors() {
        let v1 = Vector(x: 1, y: 2, z: 3)
        let v2 = Vector(x: -1, y: -2, z: -3)
        
        let result = v1.cross(v2)
        
        #expect(result.x == 0)
        #expect(result.y == 0)
        #expect(result.z == 0)
    }
    
    @Test
    func cross_perpendicularVectors() {
        let v1 = Vector(x: 3, y: 3, z: 0)
        let v2 = Vector(x: 0, y: 3, z: 3)
        
        let result = v1.cross(v2)
        
        #expect(result.x == 9.0)
        #expect(result.y == -9.0)
        #expect(result.z == 9.0)
    }

    @Test
    func tripleProduct() {
        let a = Vector(x: 20, y: 3, z: 4)
        let b = Vector(x: -5, y: 15, z: 8)
        let c = Vector.zero

        let ab = b - a
        let ac = c - a

        let result = ab.tripleProduct(ac, ab)

        assertEqual(
            result,
            .init(x: -4500.0, y: -7731.0, z: -4932.0),
            accuracy: 1e-15
        )
    }
}
