import Testing
import Geometria
import TestCommons

struct Vector3FloatingPointTests {
    typealias Vector = Vector3D
    
    @Test
    func addition_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        #expect(vec2 + vec1 == Vector(x: 5, y: 7, z: 9))
        #expect(vec1 + vec2 == Vector(x: 5, y: 7, z: 9))
    }
    
    @Test
    func subtraction_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 5, y: 7, z: 11)
        
        #expect(vec2 - vec1 == Vector(x: 4, y: 5, z: 8))
        #expect(vec1 - vec2 == Vector(x: -4, y: -5, z: -8))
    }
    
    @Test
    func multiplication_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        #expect(vec2 * vec1 == Vector(x: 4, y: 10, z: 18))
        #expect(vec1 * vec2 == Vector(x: 4, y: 10, z: 18))
    }
    
    @Test
    func division_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        #expect(vec2 / vec1 == Vector(x: 4, y: 2.5, z: 2))
        #expect(vec1 / vec2 == Vector(x: 0.25, y: 0.4, z: 0.5))
    }
    
    @Test
    func addition_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        vec1 += vec2
        
        #expect(vec1 == Vector(x: 5, y: 7, z: 9))
    }
    
    @Test
    func subtraction_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 5, y: 7, z: 11)
        
        vec1 -= vec2
        
        #expect(vec1 == Vector(x: -4, y: -5, z: -8))
    }
    
    @Test
    func multiplication_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        vec1 *= vec2
        
        #expect(vec1 == Vector(x: 4, y: 10, z: 18))
    }
    
    @Test
    func division_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2, z: 3)
        let vec2 = Vector3i(x: 4, y: 5, z: 6)
        
        vec1 /= vec2
        
        #expect(vec1 == Vector(x: 0.25, y: 0.4, z: 0.5))
    }
}
