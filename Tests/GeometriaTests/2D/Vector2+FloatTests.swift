#if ENABLE_SIMD
#if canImport(simd)

import Testing
import Geometria
import TestCommons

struct Vector2_FloatTests {
    private let accuracy: Float = 1.0e-6
    
    @Test
    func simdMatrix_identity() {
        let matrix = Vector2F.simdMatrix()
        
        assertEqual(matrix.columns.0, [1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, 1.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_translate() {
        let matrix = Vector2F.simdMatrix(translate: Vector2F(x: 10, y: -20))
        
        assertEqual(matrix.columns.0, [1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, 1.0, -20.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_scale() {
        let matrix = Vector2F.simdMatrix(scale: Vector2F(x: 10, y: -20))
        
        assertEqual(matrix.columns.0, [10.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, -20.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_rotate() {
        let matrix = Vector2F.simdMatrix(rotate: .pi)
        
        assertEqual(matrix.columns.0, [-1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0, -1.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_scalePrecedesRotation() {
        let matrix = Vector2F
            .simdMatrix(
                scale: Vector2F(x: 0.5, y: 0.75),
                rotate: .pi
            )
        
        assertEqual(matrix.columns.0, [-0.5, 0, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, -0.75, 0.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_rotationPrecedesTranslation() {
        let matrix = Vector2F
            .simdMatrix(
                rotate: .pi,
                translate: Vector2F(x: 10, y: -20)
            )
        
        assertEqual(matrix.columns.0, [-1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, -1.0, -20.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrix_scaleRotateTranslate() {
        let matrix = Vector2F
            .simdMatrix(
                scale: Vector2F(x: 0.5, y: 0.75),
                rotate: .pi,
                translate: Vector2F(x: 10, y: -20)
            )
        
        assertEqual(matrix.columns.0, [-0.5, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.columns.1, [0.0, -0.75, -20.0], accuracy: accuracy)
        assertEqual(matrix.columns.2, [0.0, 0.0, 1.0], accuracy: accuracy)
    }
    
    @Test
    func simdMatrixMultiply() {
        let matrix = Vector2F
            .simdMatrix(
                scale: Vector2F(x: 0.5, y: 0.75),
                rotate: .pi,
                translate: Vector2F(x: 10, y: -20)
            )
        
        let vec = Vector2F(x: 5.0, y: -2.0)
        
        assertEqual(vec * matrix, Vector2F(x: 7.5, y: -18.5), accuracy: accuracy)
    }
}

#endif // #if canImport(simd)
#endif // #if ENABLE_SIMD
