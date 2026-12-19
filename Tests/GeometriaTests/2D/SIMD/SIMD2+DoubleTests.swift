#if ENABLE_SIMD
#if canImport(simd)

import Testing
import Geometria
import TestCommons

struct SIMD2_DoubleTests {
    let accuracy: Double = 1.0e-15
    
    typealias Vector = SIMD2<Double>
    
    @Test
    func initRepeating() {
        let result = Vector(repeating: 1.0)
        
        #expect(result.x == 1)
        #expect(result.y == 1)
    }
    
    @Test
    func minimalComponentIndex() {
        #expect(Vector(x: -1, y: 2).minimalComponentIndex == 0)
        #expect(Vector(x: 1, y: -2).minimalComponentIndex == 1)
    }
    
    @Test
    func minimalComponentIndex_equalXY() {
        #expect(Vector(x: 1, y: 1).minimalComponentIndex == 1)
    }
    
    @Test
    func maximalComponentIndex() {
        #expect(Vector(x: -1, y: 2).maximalComponentIndex == 1)
        #expect(Vector(x: 1, y: -2).maximalComponentIndex == 0)
    }
    
    @Test
    func maximalComponentIndex_equalXY() {
        #expect(Vector(x: 1, y: 1).maximalComponentIndex == 1)
    }
    
    @Test
    func minimalComponent() {
        #expect(Vector(x: -1, y: 2).minimalComponent == -1)
        #expect(Vector(x: 1, y: -2).minimalComponent == -2)
    }
    
    @Test
    func maximalComponent() {
        #expect(Vector(x: -1, y: 2).maximalComponent == 2)
        #expect(Vector(x: 1, y: -2).maximalComponent == 1)
    }
    
    @Test
    func equatable() {
        #expect(Vector(x: 0, y: 1) == Vector(x: 0, y: 1))
        #expect(Vector(x: 1, y: 1) != Vector(x: 0, y: 1))
        #expect(Vector(x: 1, y: 0) != Vector(x: 0, y: 1))
        #expect(Vector(x: 0, y: 0) != Vector(x: 0, y: 1))
    }
    
    @Test
    func hashable() {
        #expect(Vector(x: 0, y: 1).hashValue == Vector(x: 0, y: 1).hashValue)
        #expect(Vector(x: 1, y: 1).hashValue != Vector(x: 0, y: 1).hashValue)
        #expect(Vector(x: 1, y: 0).hashValue != Vector(x: 0, y: 1).hashValue)
        #expect(Vector(x: 0, y: 0).hashValue != Vector(x: 0, y: 1).hashValue)
    }
    
    @Test
    func pointwiseMin() {
        let vec1 = Vector(x: 2, y: -3)
        let vec2 = Vector(x: -1, y: 4)
        
        #expect(Vector.pointwiseMin(vec1, vec2) == Vector(x: -1, y: -3))
    }
    
    @Test
    func pointwiseMax() {
        let vec1 = Vector(x: 2, y: -3)
        let vec2 = Vector(x: -1, y: 4)
        
        #expect(Vector.pointwiseMax(vec1, vec2) == Vector(x: 2, y: 4))
    }
    
    @Test
    func greaterThan() {
        #expect(Vector(x: 1, y: 1) > Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: 1) > Vector(x: 0, y: 0))
        #expect(!Vector(x: 1, y: 0) > Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: 0) > Vector(x: 0, y: 0))
        #expect(!Vector(x: -1, y: 0) > Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: -1) > Vector(x: 0, y: 0))
        #expect(!Vector(x: -1, y: -1) > Vector(x: 0, y: 0))
    }
    
    @Test
    func greaterThanOrEqualTo() {
        #expect(Vector(x: 1, y: 1) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: 1) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 1, y: 0) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: 0) >= Vector(x: 0, y: 0))
        #expect(!Vector(x: -1, y: 0) >= Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: -1) >= Vector(x: 0, y: 0))
        #expect(!Vector(x: -1, y: -1) >= Vector(x: 0, y: 0))
    }
    
    @Test
    func lessThan() {
        #expect(!Vector(x: 1, y: 1) < Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: 1) < Vector(x: 0, y: 0))
        #expect(!Vector(x: 1, y: 0) < Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: 0) < Vector(x: 0, y: 0))
        #expect(!Vector(x: -1, y: 0) < Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: -1) < Vector(x: 0, y: 0))
        #expect(Vector(x: -1, y: -1) < Vector(x: 0, y: 0))
    }
    
    @Test
    func lessThanOrEqualTo() {
        #expect(!Vector(x: 1, y: 1) <= Vector(x: 0, y: 0))
        #expect(!Vector(x: 0, y: 1) <= Vector(x: 0, y: 0))
        #expect(!Vector(x: 1, y: 0) <= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: 0) <= Vector(x: 0, y: 0))
        #expect(Vector(x: -1, y: 0) <= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: -1) <= Vector(x: 0, y: 0))
        #expect(Vector(x: -1, y: -1) <= Vector(x: 0, y: 0))
    }
    
    @Test
    func lengthSquared() {
        #expect(Vector(x: 3, y: 2).lengthSquared == 13)
        #expect(Vector(x: 3.0, y: 2.0).lengthSquared == 13.0)
    }
    
    @Test
    func distanceSquared() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)
        
        #expect(v1.distanceSquared(to: v2) == 800)
    }
    
    @Test
    func distanceSquared_zeroDistance() {
        let vec = Vector(x: 10, y: 20)
        
        #expect(vec.distanceSquared(to: vec) == 0.0)
    }
    
    @Test
    func dot() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)
        
        #expect(v1.dot(v2) == 1100)
    }
    
    @Test
    func cross() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)
        
        #expect(v1.cross(v2) == -200)
    }
    
    @Test
    func perpendicular() {
        let vec = Vector(x: 5, y: 1)
        
        #expect(vec.perpendicular() == Vector(x: -1, y: 5))
    }
    
    @Test
    func formPerpendicular() {
        var vec = Vector(x: 5, y: 1)
        
        vec.formPerpendicular()
        
        #expect(vec == Vector(x: -1, y: 5))
    }
    
    @Test
    func leftRotated() {
        let vec = Vector(x: 5, y: 1)
        
        #expect(vec.leftRotated() == Vector(x: -1, y: 5))
    }
    
    @Test
    func formLeftRotated() {
        var vec = Vector(x: 5, y: 1)
        
        vec.formLeftRotated()
        
        #expect(vec == Vector(x: -1, y: 5))
    }
    
    @Test
    func rightRotated() {
        let vec = Vector(x: 5, y: 1)
        
        #expect(vec.rightRotated() == Vector(x: 1, y: -5))
    }
    
    @Test
    func formRightRotated() {
        var vec = Vector(x: 5, y: 1)
        
        vec.formRightRotated()
        
        #expect(vec == Vector(x: 1, y: -5))
    }
    
    @Test
    func negate() {
        #expect(-Vector(x: 1, y: 2) == Vector(x: -1, y: -2))
    }
    
    @Test
    func negate_doubleNegateEqualsIdentity() {
        let vec = Vector(x: 1, y: 2)
        
        #expect(-(-vec) == vec)
    }
    
    @Test
    func addingProduct() {
        let a = Vector(x: 0.5, y: 0.6)
        let b = Vector(x: 1, y: 2)
        let c = Vector(x: 3, y: 5)
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 3.5)
        #expect(result.y == 10.6)
    }
    
    @Test
    func addingProductScalarVector() {
        let a = Vector(x: 0.5, y: 0.6)
        let b = 2.0
        let c = Vector(x: 3, y: 5)
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 6.5)
        #expect(result.y == 10.6)
    }
    
    @Test
    func addingProductVectorScalar() {
        let a = Vector(x: 0.5, y: 0.6)
        let b = Vector(x: 1, y: 2)
        let c = 2.0
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 2.5)
        #expect(result.y == 4.6)
    }
    
    @Test
    func roundedWithRoundingRule() {
        let vec = Vector(x: 0.5, y: 1.6)
        
        #expect(vec.rounded(.up) == Vector(x: 1, y: 2))
        #expect(vec.rounded(.down) == Vector(x: 0, y: 1))
        #expect(vec.rounded(.toNearestOrAwayFromZero) == Vector(x: 1, y: 2))
        #expect(vec.rounded(.toNearestOrEven) == Vector(x: 0, y: 2))
        #expect(vec.rounded(.towardZero) == Vector(x: 0, y: 1))
        #expect(vec.rounded(.awayFromZero) == Vector(x: 1, y: 2))
    }
    
    @Test
    func rounded() {
        let vec = Vector(x: 0.5, y: 1.6)
        
        #expect(vec.rounded() == Vector(x: 1, y: 2))
    }
    
    @Test
    func moduloOperator_vector() {
        let vec = Vector(x: 3, y: 10)
        let mod = Vector(x: 4, y: 3)
        
        let result = vec % mod
        
        #expect(result.x == 3)
        #expect(result.y == 1)
    }
    
    @Test
    func moduloOperator_scalar() {
        let vec = Vector(x: 3, y: 10)
        let mod = 4.0
        
        let result = vec % mod
        
        #expect(result.x == 3)
        #expect(result.y == 2)
    }
    
    @Test
    func floatingPointInitWithBinaryInteger() {
        let vecInt = Vector2<Int>(x: 1, y: 2)
        
        let vec = Vector(vecInt)
        
        #expect(vec.x == 1)
        #expect(vec.y == 2)
    }
    
    // Ensure the original overloaded init from simd module still works without
    // ambiguities
    @Test
    func floatingPointInitWithBinaryInteger_simd() {
        let vecInt = SIMD2<Int>(x: 1, y: 2)
        
        let vec = SIMD2<Double>(vecInt)
        
        #expect(vec.x == 1)
        #expect(vec.y == 2)
    }
    
    @Test
    func angle() {
        let vec = Vector(x: -10, y: 10)
        
        #expect(vec.angle == .pi * (3.0 / 4.0))
    }
    
    @Test
    func length() {
        #expect(Vector(x: 3, y: 2).length == 3.605551275463989)
    }
    
    @Test
    func powFactor_double() {
        let vec = Vector(x: 2, y: 3)
        
        let result = Vector.pow(vec, 5.0)
        
        #expect(result.x == 32)
        #expect(result.y == 243)
    }
    
    @Test
    func powFactor_double_negativeBase() {
        let vec = Vector(x: -1, y: -2)
        
        let result = Vector.pow(vec, 3.0)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
    }
    
    @Test
    func powFactor_integer() {
        let vec = Vector(x: 2, y: 3)
        
        let result = Vector.pow(vec, 5)
        
        #expect(result.x == 32)
        #expect(result.y == 243)
    }
    
    @Test
    func powFactor_integer_negativeBase() {
        let vec = Vector(x: -1, y: -2)
        
        let result = Vector.pow(vec, 3)
        
        #expect(result.x == -1)
        #expect(result.y == -8)
    }
    
    @Test
    func powVector() {
        let vec = Vector(x: 2, y: 3)
        let power = Vector(x: 5, y: 6)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x == 32)
        #expect(result.y == 729)
    }
    
    @Test
    func powVector_negativeBase() {
        let vec = Vector(x: -2, y: -3)
        let power = Vector(x: 5, y: 6)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
    }
    
    @Test
    func rotatedBy() {
        let vec = Vector(x: 5, y: 0)
        
        let result = vec.rotated(by: .pi / 2)
        
        #expect(abs(result.x - 0) <= 0.0000000001)
        #expect(abs(result.y - 5) <= 0.0000000001)
    }
    
    @Test
    func rotateBy() {
        var vec = Vector(x: 5, y: 0)
        
        vec.rotate(by: .pi / 2)
        
        #expect(abs(vec.x - 0) <= 0.0000000001)
        #expect(abs(vec.y - 5) <= 0.0000000001)
    }
    
    @Test
    func rotatedByAround() {
        let vec = Vector(x: 5, y: 0)
        
        let result = vec.rotated(by: .pi / 2, around: Vector(x: 5, y: 5))
        
        #expect(abs(result.x - 10) <= 0.0000000001)
        #expect(abs(result.y - 5) <= 0.0000000001)
    }
    
    @Test
    func distanceTo() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)
        
        #expect(abs(v1.distance(to: v2) - 28.284271247461902) <= accuracy)
    }
    
    @Test
    func distanceTo_zeroDistance() {
        let vec = Vector(x: 10, y: 20)
        
        #expect(vec.distance(to: vec) == 0.0)
    }
    
    @Test
    func normalize() {
        var vec = Vector(x: -10, y: 20)
        
        vec.normalize()
        
        assertEqual(
            vec,
            Vector(x: -0.4472135954999579, y: 0.8944271909999159),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalize_zero() {
        var vec = Vector(x: 0, y: 0)
        
        vec.normalize()
        
        #expect(vec == .zero)
    }
    
    @Test
    func normalized() {
        let vec = Vector(x: -10, y: 20)
        
        assertEqual(
            vec.normalized(),
            Vector(x: -0.4472135954999579, y: 0.8944271909999159),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalized_zero() {
        let vec = Vector(x: 0, y: 0)
        
        #expect(vec.normalized() == .zero)
    }
    
    @Test
    func matrix_identity() {
        let matrix = Vector.matrix()
        
        assertEqual(matrix.column1, [1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, 1.0, 0.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_translate() {
        let matrix = Vector.matrix(translate: Vector(x: 10, y: -20))
        
        assertEqual(matrix.column1, [1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, 1.0, -20.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_scale() {
        let matrix = Vector.matrix(scale: Vector(x: 10, y: -20))
        
        assertEqual(matrix.column1, [10.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -20.0, 0.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_rotate() {
        let matrix = Vector.matrix(rotate: .pi)
        
        assertEqual(matrix.column1, [-1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0, -1.0, 0.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_scalePrecedesRotation() {
        let matrix = Vector.matrix(
            scale: Vector(x: 0.5, y: 0.75),
            rotate: .pi
        )
        
        assertEqual(matrix.column1, [-0.5, 0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -0.75, 0.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_rotationPrecedesTranslation() {
        let matrix = Vector.matrix(
            rotate: .pi,
            translate: Vector(x: 10, y: -20)
        )
        
        assertEqual(matrix.column1, [-1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -1.0, -20.0], accuracy: accuracy)
    }
    
    @Test
    func matrix_scaleRotateTranslate() {
        let matrix = Vector.matrix(
            scale: Vector(x: 0.5, y: 0.75),
            rotate: .pi,
            translate: Vector(x: 10, y: -20)
        )
        
        assertEqual(matrix.column1, [-0.5, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -0.75, -20.0], accuracy: accuracy)
    }
    
    @Test
    func multiplyMatrix() {
        let matrix = Matrix3x2D(m11: 2, m12: 3, m21: 4, m22: 5, m31: 6, m32: 7)
        let vec = Vector(x: 1, y: 2)
        
        assertEqual(vec * matrix, Vector(x: 16.0, y: 20.0), accuracy: accuracy)
    }
    
    @Test
    func multiplyMatrix_inPlace() {
        let matrix = Matrix3x2D.translation(x: 10, y: 20)
        var vec = Vector(x: 1, y: 2)
        
        vec *= matrix
        
        #expect(vec == Vector(x: 11.0, y: 22.0))
    }
    
    @Test
    func averageVector() {
        let list = [
            Vector(x: -1, y: -1),
            Vector(x: 0, y: 0),
            Vector(x: 10, y: 7)
        ]
        
        #expect(list.averageVector() == Vector(x: 3, y: 2))
    }
    
    @Test
    func averageVector_emptyCollection() {
        let list: [Vector] = []
        
        #expect(list.averageVector() == Vector.zero)
    }
    
    @Test
    func floor() {
        let vec = Vector(x: 0.5, y: 1.6)
        
        #expect(vec.floor() == Vector(x: 0, y: 1))
    }
    
    @Test
    func ceil() {
        let vec = Vector(x: 0.5, y: 1.6)
        
        #expect(vec.ceil() == Vector(x: 1, y: 2))
    }
    
    @Test
    func absolute() {
        let vec = Vector(x: -1, y: -2)
        
        #expect(vec.absolute == Vector(x: 1, y: 2))
    }
    
    @Test
    func absolute_mixedPositiveNegative() {
        let vec = Vector(x: -1, y: 2)
        
        #expect(vec.absolute == Vector(x: 1, y: 2))
    }
    
    @Test
    func absolute_positive() {
        let vec = Vector(x: 1, y: 2)
        
        #expect(vec.absolute == Vector(x: 1, y: 2))
    }
    
    @Test
    func sign() {
        #expect(Vector(x: 0.0, y: 0.0).sign == .init(x: 0.0, y: 0.0))
        #expect(Vector(x: -0.0, y: -0.0).sign == .init(x: 0.0, y: 0.0))
        #expect(Vector(x: -1.0, y: 1.0).sign == .init(x: -1.0, y: 1.0))
        #expect(Vector(x: 5.0, y: -4.0).sign == .init(x: 1.0, y: -1.0))
    }
    
    @Test
    func signedDistanceTo() {
        let vec = Vector(x: -2, y: 3)
        
        #expect(vec.signedDistance(to: vec) == 0.0)
        #expect(vec.signedDistance(to: .init(x: 2, y: 5)) == 4.47213595499958)
    }
}

#endif // #if canImport(simd)
#endif // #if ENABLE_SIMD
