import Testing
import Geometria
import TestCommons

struct VectorSignedTests {
    @Test
    func withSignOf() {
        let vec1 = Vector3D(x: 5.0, y: -4.0, z: 3.0)
        let vec2 = Vector3D(x: -1.0, y: 1.0, z: 0.0)
        
        #expect(vec1.withSign(of: vec2) == .init(x: -5.0, y: 4.0, z: 0.0))
    }
    
    @Test
    func absolute() {
        let vec = Vector2D(x: -1, y: -2)
        
        #expect(abs(vec) == Vector2D(x: 1, y: 2))
    }
    
    @Test
    func absolute_mixedPositiveNegative() {
        let vec = Vector2D(x: -1, y: 2)
        
        #expect(abs(vec) == Vector2D(x: 1, y: 2))
    }
    
    @Test
    func absolute_positive() {
        let vec = Vector2D(x: 1, y: 2)
        
        #expect(abs(vec) == Vector2D(x: 1, y: 2))
    }
}
