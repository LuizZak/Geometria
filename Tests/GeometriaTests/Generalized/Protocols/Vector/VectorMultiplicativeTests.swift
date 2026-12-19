import Testing
import Geometria
import TestCommons

struct VectorMultiplicativeTests {
    typealias Vector = Vector2D
    
    @Test
    func distanceSquared() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)
        
        #expect(v1.distanceSquared(to: v2) == 800)
    }
    
    @Test
    func distanceSquared_zeroDistance() {
        let vec = Vector2D(x: 10, y: 20)
        
        #expect(vec.distanceSquared(to: vec) == 0.0)
    }
    
    @Test
    func lengthSquared() {
        #expect(Vector2D(x: 3.0, y: 2.0).lengthSquared == 13.0)
    }
    
    @Test
    func dot() {
        let v1 = Vector2D(x: 2, y: -3)
        let v2 = Vector2D(x: 5, y: 7)
        
        #expect(v1.dot(v2) == -11.0)
    }
    
    @Test
    func lerp() {
        let v1 = Vector2D(x: 10, y: 20)
        let v2 = Vector2D(x: 30, y: 40)
        
        #expect(Vector2D.lerp(start: v1, end: v2, amount: -1) == Vector2D(x: -10, y: 0))
        #expect(Vector2D.lerp(start: v1, end: v2, amount: 0) == v1)
        #expect(Vector2D.lerp(start: v1, end: v2, amount: 0.5) == Vector2D(x: 20, y: 30))
        #expect(Vector2D.lerp(start: v1, end: v2, amount: 1) == v2)
        #expect(Vector2D.lerp(start: v1, end: v2, amount: 2) == Vector2D(x: 50, y: 60))
    }

    @Test
    func multiplication_inPlace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector(x: 3, y: 4)
        
        vec1 *= vec2
        
        #expect(vec1 == Vector(x: 3, y: 8))
    }
    
    @Test
    func multiplication_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2)
        
        vec1 *= 2
        
        #expect(vec1 == Vector(x: 2, y: 4))
    }
}
