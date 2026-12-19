import Testing
import Geometria
import TestCommons

struct Vector2FloatingPointTests {
    let accuracy: Double = 1.0e-15
    typealias Vector = Vector2D
    
    @Test
    func addition_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        #expect(vec2 + vec1 == Vector(x: 4, y: 6))
        #expect(vec1 + vec2 == Vector(x: 4, y: 6))
    }
    
    @Test
    func subtraction_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 5)
        
        #expect(vec2 - vec1 == Vector(x: 2, y: 3))
        #expect(vec1 - vec2 == Vector(x: -2, y: -3))
    }
    
    @Test
    func multiplication_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        #expect(vec2 * vec1 == Vector(x: 3, y: 8))
        #expect(vec1 * vec2 == Vector(x: 3, y: 8))
    }
    
    @Test
    func division_floatingPoint_binaryNumber() {
        let vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        #expect(vec2 / vec1 == Vector(x: 3, y: 2))
        #expect(vec1 / vec2 == Vector(x: 0.3333333333333333, y: 0.5))
    }
    
    @Test
    func addition_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        vec1 += vec2
        
        #expect(vec1 == Vector(x: 4, y: 6))
    }
    
    @Test
    func subtraction_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 5)
        
        vec1 -= vec2
        
        #expect(vec1 == Vector(x: -2, y: -3))
    }
    
    @Test
    func multiplication_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        vec1 *= vec2
        
        #expect(vec1 == Vector(x: 3, y: 8))
    }
    
    @Test
    func division_floatingPoint_binaryNumber_inPLace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector2i(x: 3, y: 4)
        
        vec1 /= vec2
        
        #expect(vec1 == Vector(x: 0.3333333333333333, y: 0.5))
    }
    
    @Test
    func distanceTo() {
        let v1 = Vector3D(x: 10, y: 20, z: 30)
        let v2 = Vector3D(x: 40, y: 50, z: 60)
        
        #expect(abs(v1.distance(to: v2) - 51.96152422706632) <= accuracy)
    }
    
    @Test
    func distanceTo_zeroDistance() {
        let vec = Vector3D(x: 10, y: 20, z: 30)
        
        #expect(vec.distance(to: vec) == 0.0)
    }
    
    @Test
    func normalize() {
        var vec = Vector3D(x: -10, y: 20, z: 15.0)
        
        vec.normalize()
        
        assertEqual(
            vec,
            Vector3D(
                x: -0.3713906763541037,
                y: 0.7427813527082074,
                z: 0.5570860145311556
            ),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalize_zero() {
        var vec = Vector3D(x: 0, y: 0, z: 0)
        
        vec.normalize()
        
        #expect(vec == .zero)
    }
    
    @Test
    func normalized() {
        let vec = Vector3D(x: -10, y: 20, z: 15.0)
        
        assertEqual(
            vec.normalized(),
            Vector3D(
                x: -0.3713906763541037,
                y: 0.7427813527082074,
                z: 0.5570860145311556
            ),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalized_zero() {
        let vec = Vector3D(x: 0, y: 0, z: 0)
        
        #expect(vec.normalized() == .zero)
    }
}
