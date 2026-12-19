#if ENABLE_SIMD
#if canImport(simd)

import Testing
import Geometria
import TestCommons

struct SIMD3_DoubleTests {
    let accuracy: Double = 1.0e-15
    
    typealias Vector = SIMD3<Double>
    
    @Test
    func initRepeating() {
        let result = Vector(repeating: 1.0)
        
        #expect(result.x == 1)
        #expect(result.y == 1)
        #expect(result.z == 1)
    }
    
    @Test
    func maximalComponentIndex() {
        #expect(Vector(x: 4, y: 2, z: 3).maximalComponentIndex == 0)
        #expect(Vector(x: 4, y: 3, z: 2).maximalComponentIndex == 0)
        #expect(Vector(x: 1, y: 4, z: 3).maximalComponentIndex == 1)
        #expect(Vector(x: 3, y: 4, z: 1).maximalComponentIndex == 1)
        #expect(Vector(x: 1, y: 2, z: 4).maximalComponentIndex == 2)
        #expect(Vector(x: 3, y: 2, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func maximalComponentIndex_equalMaxXY() {
        #expect(Vector(x: 4, y: 4, z: 3).maximalComponentIndex == 1)
    }
    
    @Test
    func maximalComponentIndex_equalMaxXZ() {
        #expect(Vector(x: 4, y: 2, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func maximalComponentIndex_equalMaxYZ() {
        #expect(Vector(x: 1, y: 4, z: 4).maximalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex() {
        #expect(Vector(x: -1, y: 2, z: 3).minimalComponentIndex == 0)
        #expect(Vector(x: -1, y: 3, z: 2).minimalComponentIndex == 0)
        #expect(Vector(x: 1, y: -2, z: 3).minimalComponentIndex == 1)
        #expect(Vector(x: 3, y: -2, z: 1).minimalComponentIndex == 1)
        #expect(Vector(x: 1, y: 2, z: -3).minimalComponentIndex == 2)
        #expect(Vector(x: 2, y: 1, z: -3).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex_equalMinXY() {
        #expect(Vector(x: -1, y: -1, z: 3).minimalComponentIndex == 1)
    }
    
    @Test
    func minimalComponentIndex_equalMinXZ() {
        #expect(Vector(x: -1, y: 2, z: -1).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponentIndex_equalMinYZ() {
        #expect(Vector(x: 1, y: -1, z: -1).minimalComponentIndex == 2)
    }
    
    @Test
    func minimalComponent() {
        #expect(Vector(x: -1, y: 2, z: 3).minimalComponent == -1)
        #expect(Vector(x: 1, y: -2, z: 3).minimalComponent == -2)
        #expect(Vector(x: 1, y: 2, z: -3).minimalComponent == -3)
    }
    
    @Test
    func maximalComponent() {
        #expect(Vector(x: -1, y: 2, z: 3).maximalComponent == 3)
        #expect(Vector(x: 1, y: -2, z: 3).maximalComponent == 3)
        #expect(Vector(x: 1, y: 3, z: 2).maximalComponent == 3)
        #expect(Vector(x: 1, y: 2, z: -3).maximalComponent == 2)
    }
    
    @Test
    func pointwiseMin() {
        let vec1 = Vector(x: 2, y: -3, z: 5)
        let vec2 = Vector(x: -1, y: 4, z: -6)
        
        #expect(Vector.pointwiseMin(vec1, vec2) == Vector(x: -1, y: -3, z: -6))
    }
    
    @Test
    func pointwiseMax() {
        let vec1 = Vector(x: 2, y: -3, z: 5)
        let vec2 = Vector(x: -1, y: 4, z: -6)
        
        #expect(Vector.pointwiseMax(vec1, vec2) == Vector(x: 2, y: 4, z: 5))
    }
    
    @Test
    func greaterThan() {
        #expect(Vector(x: 1, y: 1, z: 1) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 1, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 1, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: -1, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: -1, z: 0) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 0, z: -1) > Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: -1, y: -1, z: -1) > Vector(x: 0, y: 0, z: 0))
    }
    
    @Test
    func greaterThanOrEqualTo() {
        #expect(Vector(x: 1, y: 1, z: 1) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 1, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 1, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 1, y: 1, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: -1, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: -1, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 0, z: -1) >= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: -1, y: -1, z: -1) >= Vector(x: 0, y: 0, z: 0))
    }
    
    @Test
    func lessThan() {
        #expect(!Vector(x: 1, y: 1, z: 1) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 1, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 1, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: -1, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: -1, z: 0) < Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 0, z: -1) < Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: -1, y: -1, z: -1) < Vector(x: 0, y: 0, z: 0))
    }
    
    @Test
    func lessThanOrEqualTo() {
        #expect(!Vector(x: 1, y: 1, z: 1) <= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 0, y: 1, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(!Vector(x: 1, y: 1, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: -1, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: -1, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 0, z: -1) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: -1, y: -1, z: -1) <= Vector(x: 0, y: 0, z: 0))
    }
    
    @Test
    func lengthSquared() {
        #expect(Vector(x: 3, y: 2, z: 1).lengthSquared == 14)
        #expect(Vector(x: 3.0, y: 2.0, z: 1.0).lengthSquared == 14.0)
    }
    
    @Test
    func distanceSquared() {
        let v1 = Vector(x: 10, y: 20, z: 30)
        let v2 = Vector(x: 40, y: 50, z: 60)
        
        #expect(v1.distanceSquared(to: v2) == 2700)
    }
    
    @Test
    func distanceSquared_zeroDistance() {
        let vec = Vector(x: 10, y: 20, z: 30)
        
        #expect(vec.distanceSquared(to: vec) == 0.0)
    }
    
    @Test
    func dot() {
        let v1 = Vector(x: 10, y: 20, z: 30)
        let v2 = Vector(x: 40, y: 50, z: 60)
        
        #expect(v1.dot(v2) == 3200)
    }
    
    @Test
    func absolute() {
        let vec = Vector(x: -1, y: -2, z: -3)
        
        #expect(vec.absolute == Vector(x: 1, y: 2, z: 3))
    }
    
    @Test
    func absolute_mixedPositiveNegative() {
        let vec = Vector(x: -1, y: 2, z: 3)
        
        #expect(vec.absolute == Vector(x: 1, y: 2, z: 3))
    }
    
    @Test
    func absolute_positive() {
        let vec = Vector(x: 1, y: 2, z: 3)
        
        #expect(vec.absolute == Vector(x: 1, y: 2, z: 3))
    }
    
    @Test
    func sign() {
        #expect(Vector(x: 0.0, y: 0.0, z: 0.0).sign == .init(x: 0.0, y: 0.0, z: 0.0))
        #expect(Vector(x: -0.0, y: -0.0, z: -0.0).sign == .init(x: 0.0, y: 0.0, z: 0.0))
        #expect(Vector(x: -1.0, y: 1.0, z: -1.0).sign == .init(x: -1.0, y: 1.0, z: -1.0))
        #expect(Vector(x: 5.0, y: -4.0, z: 1.0).sign == .init(x: 1.0, y: -1.0, z: 1.0))
    }
    
    @Test
    func negate() {
        #expect(-Vector(x: 1, y: 2, z: 3) == Vector(x: -1, y: -2, z: -3))
    }
    
    @Test
    func negate_doubleNegateEqualsIdentity() {
        let vec = Vector(x: 1, y: 2, z: 3)
        
        #expect(-(-vec) == vec)
    }
    
    @Test
    func addingProduct() {
        let a = Vector(x: 0.5, y: 0.6, z: 0.7)
        let b = Vector(x: 1, y: 2, z: 3)
        let c = Vector(x: 5, y: 7, z: 11)
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 5.5)
        #expect(result.y == 14.6)
        #expect(result.z == 33.7)
    }
    
    @Test
    func addingProductScalarVector() {
        let a = Vector(x: 0.5, y: 0.6, z: 0.7)
        let b = 2.0
        let c = Vector(x: 5, y: 7, z: 11)
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 10.5)
        #expect(result.y == 14.6)
        #expect(result.z == 22.7)
    }
    
    @Test
    func addingProductVectorScalar() {
        let a = Vector(x: 0.5, y: 0.6, z: 0.7)
        let b = Vector(x: 1, y: 2, z: 3)
        let c = 2.0
        
        let result = a.addingProduct(b, c)
        
        #expect(result.x == 2.5)
        #expect(result.y == 4.6)
        #expect(result.z == 6.7)
    }
    
    @Test
    func roundedWithRoundingRule() {
        let vec = Vector(x: 0.5, y: 1.6, z: 3.1)
        
        #expect(vec.rounded(.up) == Vector(x: 1, y: 2, z: 4))
        #expect(vec.rounded(.down) == Vector(x: 0, y: 1, z: 3))
        #expect(vec.rounded(.toNearestOrAwayFromZero) == Vector(x: 1, y: 2, z: 3))
        #expect(vec.rounded(.toNearestOrEven) == Vector(x: 0, y: 2, z: 3))
        #expect(vec.rounded(.towardZero) == Vector(x: 0, y: 1, z: 3))
        #expect(vec.rounded(.awayFromZero) == Vector(x: 1, y: 2, z: 4))
    }
    
    @Test
    func rounded() {
        let vec = Vector(x: 0.5, y: 1.6, z: 3.1)
        
        #expect(vec.rounded() == Vector(x: 1, y: 2, z: 3))
    }
    
    @Test
    func floor() {
        let vec = Vector(x: 0.5, y: 1.6, z: 3.1)
        
        #expect(vec.floor() == Vector(x: 0, y: 1, z: 3))
    }
    
    @Test
    func ceil() {
        let vec = Vector(x: 0.5, y: 1.6, z: 3.1)
        
        #expect(vec.ceil() == Vector(x: 1, y: 2, z: 4))
    }
    
    @Test
    func moduloOperator_vector() {
        let vec = Vector(x: 3, y: 10, z: 7)
        let mod = Vector(x: 4, y: 3, z: 5)
        
        let result = vec % mod
        
        #expect(result.x == 3)
        #expect(result.y == 1)
        #expect(result.z == 2)
    }
    
    @Test
    func moduloOperator_scalar() {
        let vec = Vector(x: 3, y: 10, z: 7)
        let mod = 4.0
        
        let result = vec % mod
        
        #expect(result.x == 3)
        #expect(result.y == 2)
        #expect(result.z == 3)
    }
    
    @Test
    func floatingPointInitWithBinaryInteger() {
        let vecInt = Vector3i(x: 1, y: 2, z: 3)
        
        let vec = SIMD3<Double>(vecInt)
        
        #expect(vec.x == 1)
        #expect(vec.y == 2)
        #expect(vec.z == 3)
    }
    
    // Ensure the original overloaded init from simd module still works without
    // ambiguities
    @Test
    func floatingPointInitWithBinaryInteger_simd() {
        let vecInt = SIMD3<Int>(x: 1, y: 2, z: 3)
        
        let vec = SIMD3<Double>(vecInt)
        
        #expect(vec.x == 1)
        #expect(vec.y == 2)
        #expect(vec.z == 3)
    }
    
    @Test
    func length() {
        #expect(abs(Vector(x: 3, y: 2, z: 1).length - 3.7416573867739413) <= accuracy)
    }
    
    @Test
    func powFactor_double() {
        let vec = Vector(x: 2, y: 3, z: 5)
        
        let result = Vector.pow(vec, 6.0)
        
        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }
    
    @Test
    func powFactor_double_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5)
        
        let result = Vector.pow(vec, 6.0)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
    }
    
    @Test
    func powFactor_integer() {
        let vec = Vector(x: 2, y: 3, z: 5)
        
        let result = Vector.pow(vec, 6)
        
        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }
    
    @Test
    func powFactor_integer_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5)
        
        let result = Vector.pow(vec, 6)
        
        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }
    
    @Test
    func powVector() {
        let vec = Vector(x: 2, y: 3, z: 5)
        let power = Vector(x: 6, y: 7, z: 8)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x == 64)
        #expect(result.y == 2187)
        #expect(result.z == 390625)
    }
    
    @Test
    func powVector_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5)
        let power = Vector(x: 6, y: 7, z: 8)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
    }
    
    @Test
    func distanceTo() {
        let v1 = Vector(x: 10, y: 20, z: 30)
        let v2 = Vector(x: 40, y: 50, z: 60)
        
        #expect(abs(v1.distance(to: v2) - 51.96152422706632) <= accuracy)
    }
    
    @Test
    func distanceTo_zeroDistance() {
        let vec = Vector(x: 10, y: 20, z: 30)
        
        #expect(vec.distance(to: vec) == 0.0)
    }
    
    @Test
    func signedDistanceTo() {
        let vec = Vector(x: -2, y: 3, z: 1)
        
        #expect(vec.signedDistance(to: vec) == 0.0)
        #expect(vec.signedDistance(to: .init(x: 2, y: 5, z: 2)) == 4.58257569495584)
    }
    
    @Test
    func normalize() {
        var vec = Vector(x: -10, y: 20, z: 15.0)
        
        vec.normalize()
        
        assertEqual(
            vec,
            Vector(
                x: -0.3713906763541037,
                y: 0.7427813527082074,
                z: 0.5570860145311556
            ),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalize_zero() {
        var vec = Vector(x: 0, y: 0, z: 0)
        
        vec.normalize()
        
        #expect(vec == .zero)
    }
    
    @Test
    func normalized() {
        let vec = Vector(x: -10, y: 20, z: 15.0)
        
        assertEqual(
            vec.normalized(),
            Vector(
                x: -0.3713906763541037,
                y: 0.7427813527082074,
                z: 0.5570860145311556
            ),
            accuracy: accuracy
        )
    }
    
    @Test
    func normalized_zero() {
        let vec = Vector(x: 0, y: 0, z: 0)
        
        #expect(vec.normalized() == .zero)
    }
    
    @Test
    func azimuth() {
        #expect(Vector(x: 1, y: 1, z: -1).azimuth == 0.7853981633974483)
        #expect(Vector(x: 1, y: 1, z: 0).azimuth == 0.7853981633974483)
        #expect(Vector(x: 1, y: 1, z: 1).azimuth == 0.7853981633974483)
    }
    
    @Test
    func elevation() {
        #expect(Vector(x: 0, y: 0, z: 1).elevation == Double.pi / 2)
        #expect(Vector(x: 0, y: 0, z: -1).elevation == -Double.pi / 2)
        #expect(Vector(x: -1, y: -1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector(x: 1, y: -1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector(x: 1, y: 1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector(x: -1, y: 1, z: 1).elevation == 0.6154797086703875)
    }
    
    @Test
    func elevation_zeroZ() {
        #expect(Vector(x: -1, y: -1, z: 0).elevation == 0)
        #expect(Vector(x: 1, y: -1, z: 0).elevation == 0)
        #expect(Vector(x: 1, y: 1, z: 0).elevation == 0)
        #expect(Vector(x: -1, y: 1, z: 0).elevation == 0)
    }
    
    @Test
    func elevation_zeroLength() {
        #expect(Vector.zero.elevation == 0)
    }
}

#endif // #if canImport(simd)
#endif // #if ENABLE_SIMD
