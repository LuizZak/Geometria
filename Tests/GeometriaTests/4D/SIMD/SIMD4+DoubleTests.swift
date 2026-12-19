#if ENABLE_SIMD
#if canImport(simd)

import Testing
import Geometria
import TestCommons

struct SIMD4_DoubleTests {
    typealias Vector = SIMD4<Double>
    
    @Test
    func codable() throws {
        let sut = Vector(x: 0, y: 1, z: 2, w: 3)
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()
        
        let data = try encoder.encode(sut)
        let result = try decoder.decode(Vector.self, from: data)
        
        #expect(sut == result)
    }
    
    @Test
    func initXYZW() {
        let sut = Vector(x: 1, y: 2, z: 3, w: 4)
        
        #expect(sut.x == 1)
        #expect(sut.y == 2)
        #expect(sut.z == 3)
        #expect(sut.w == 4)
    }
    
    @Test
    func initRepeating() {
        let sut = Vector(repeating: 1)
        
        #expect(sut.x == 1)
        #expect(sut.y == 1)
        #expect(sut.z == 1)
        #expect(sut.w == 1)
    }
    
    @Test
    func description() {
        let sut = Vector(x: 1, y: 2, z: 3, w: 4)
        
        #expect(sut.description == "SIMD4<Double>(1.0, 2.0, 3.0, 4.0)")
    }
}

// MARK: VectorComparable Conformance

extension SIMD4_DoubleTests {
    @Test
    func pointwiseMin() {
        let vec1 = Vector(x: 2, y: -3, z: 5, w: 1)
        let vec2 = Vector(x: -1, y: 4, z: -6, w: 0)
        
        #expect(Vector.pointwiseMin(vec1, vec2) == Vector(x: -1, y: -3, z: -6, w: 0))
    }
    
    @Test
    func pointwiseMax() {
        let vec1 = Vector(x: 2, y: -3, z: 5, w: 1)
        let vec2 = Vector(x: -1, y: 4, z: -6, w: 0)
        
        #expect(Vector.pointwiseMax(vec1, vec2) == Vector(x: 2, y: 4, z: 5, w: 1))
    }
    
    @Test
    func greaterThan() {
        #expect(Vector(x: 1, y: 1, z: 1, w: 1) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 1, z: 0, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 0, z: 0, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 1, z: 0, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 0, z: 0, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: -1, y: 0, z: 0, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: -1, z: 0, w: -1) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 0, z: -1, w: 0) > Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: -1, y: -1, z: -1, w: -1) > Vector(x: 0, y: 0, z: 0, w: 0))
    }
    
    @Test
    func greaterThanOrEqualTo() {
        #expect(Vector(x: 1, y: 1, z: 1, w: 1) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 0, y: 1, z: 0, w: 0) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 1, y: 0, z: 0, w: 0) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 1, y: 1, z: 0, w: 1) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 0, y: 0, z: 0, w: 0) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: -1, y: 0, z: 0, w: 0) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: -1, z: 0, w: -1) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 0, z: -1, w: 0) >= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: -1, y: -1, z: -1, w: -1) >= Vector(x: 0, y: 0, z: 0, w: 0))
    }
    
    @Test
    func lessThan() {
        #expect(!Vector(x: 1, y: 1, z: 1, w: 1) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 1, z: 0, w: 0) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 0, z: 0, w: 0) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 1, z: 0, w: 1) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 0, z: 0, w: 0) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: -1, y: 0, z: 0, w: 0) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: -1, z: 0, w: -1) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 0, z: -1, w: 0) < Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: -1, y: -1, z: -1, w: -1) < Vector(x: 0, y: 0, z: 0, w: 0))
    }
    
    @Test
    func lessThanOrEqualTo() {
        #expect(!Vector(x: 1, y: 1, z: 1, w: 1) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 0, y: 1, z: 0, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 0, z: 0, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(!Vector(x: 1, y: 1, z: 0, w: 1) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 0, y: 0, z: 0, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: -1, y: 0, z: 0, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 0, y: -1, z: 0, w: -1) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: 0, y: 0, z: -1, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
        #expect(Vector(x: -1, y: -1, z: -1, w: 0) <= Vector(x: 0, y: 0, z: 0, w: 0))
    }
}

// MARK: AdditiveArithmetic Conformance

extension SIMD4_DoubleTests {
    @Test
    func zero() {
        let result = Vector.zero
        
        #expect(result.x == 0)
        #expect(result.y == 0)
        #expect(result.z == 0)
        #expect(result.w == 0)
    }
}

// MARK: VectorAdditive Conformance

extension SIMD4_DoubleTests {
    @Test
    func addition() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: 7, w: 8)
        
        let result = vec1 + vec2
        
        #expect(result.x == 6)
        #expect(result.y == 8)
        #expect(result.z == 10)
        #expect(result.w == 12)
    }
    
    @Test
    func addition_isCommutative() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: 7, w: 8)
        
        #expect(vec1 + vec2 == vec2 + vec1)
    }
    
    @Test
    func addition_withScalar() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let num = 5.0
        
        let result = vec1 + num
        
        #expect(result.x == 6)
        #expect(result.y == 7)
        #expect(result.z == 8)
        #expect(result.w == 9)
    }
    
    @Test
    func subtraction() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 7, y: 11, z: 13, w: 17)
        
        let result = vec1 - vec2
        
        #expect(result.x == -6)
        #expect(result.y == -9)
        #expect(result.z == -10)
        #expect(result.w == -13)
    }
    
    @Test
    func subtraction_withScalar() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let num = 5.0
        
        let result = vec1 - num
        
        #expect(result.x == -4)
        #expect(result.y == -3)
        #expect(result.z == -2)
        #expect(result.w == -1)
    }
    
    @Test
    func addition_inPlace() {
        var vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: 7, w: 8)
        
        vec1 += vec2
        
        #expect(vec1.x == 6)
        #expect(vec1.y == 8)
        #expect(vec1.z == 10)
        #expect(vec1.w == 12)
    }
    
    @Test
    func addition_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        
        vec1 += 5.0
        
        #expect(vec1.x == 6)
        #expect(vec1.y == 7)
        #expect(vec1.z == 8)
        #expect(vec1.w == 9)
    }
    
    @Test
    func subtraction_inPlace() {
        var vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 7, y: 11, z: 13, w: 17)
        
        vec1 -= vec2
        
        #expect(vec1.x == -6)
        #expect(vec1.y == -9)
        #expect(vec1.z == -10)
        #expect(vec1.w == -13)
    }
    
    @Test
    func subtraction_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        
        vec1 -= 5.0
        
        #expect(vec1.x == -4)
        #expect(vec1.y == -3)
        #expect(vec1.z == -2)
        #expect(vec1.w == -1)
    }
}

// MARK: VectorMultiplicative Conformance

extension SIMD4_DoubleTests {
    @Test
    func one() {
        let result = Vector.one
        
        #expect(result.x == 1)
        #expect(result.y == 1)
        #expect(result.z == 1)
        #expect(result.w == 1)
    }
    
    @Test
    func dot() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: -5)
        let vec2 = Vector(x: -7, y: 11, z: 13, w: 17)
        
        let result = vec1.dot(vec2)
        
        #expect(result == -31)
    }
    
    @Test
    func multiplication() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        
        let result = vec1 * vec2
        
        #expect(result.x == -5)
        #expect(result.y == 12)
        #expect(result.z == -21)
        #expect(result.w == 32)
    }
    
    @Test
    func multiplication_isCommutative() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        
        #expect(vec1 * vec2 == vec2 * vec1)
    }
    
    @Test
    func multiplication_inPlace() {
        var vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        
        vec1 *= vec2
        
        #expect(vec1.x == -5)
        #expect(vec1.y == 12)
        #expect(vec1.z == -21)
        #expect(vec1.w == 32)
    }
    
    @Test
    func multiplication_withScalar() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let num = 5.0
        
        let result = vec1 * num
        
        #expect(result.x == 5)
        #expect(result.y == 10)
        #expect(result.z == 15)
        #expect(result.w == 20)
    }
    
    @Test
    func multiplication_withScalar_isCommutative() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let num = 5.0
        
        #expect(vec1 * num == num * vec1)
    }
    
    @Test
    func multiplication_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let num = 5.0
        
        vec1 *= num
        
        #expect(vec1.x == 5)
        #expect(vec1.y == 10)
        #expect(vec1.z == 15)
        #expect(vec1.w == 20)
    }
}

// MARK: VectorSigned Conformance

extension SIMD4_DoubleTests {
    @Test
    func absolute() {
        let sut = Vector(x: 0, y: -1, z: 2, w: -3)
        
        let result = sut.absolute
        
        #expect(result.x == 0)
        #expect(result.y == 1)
        #expect(result.z == 2)
        #expect(result.w == 3)
    }
    
    @Test
    func sign_mixedSigns() {
        let sut = Vector(x: 0, y: -1, z: 2, w: -3)
        
        let result = sut.sign
        
        #expect(result.x == 0)
        #expect(result.y == -1)
        #expect(result.z == 1)
        #expect(result.w == -1)
    }
    
    @Test
    func sign_allZeros() {
        let sut = Vector(x: 0, y: 0, z: 0, w: 0)
        
        let result = sut.sign
        
        #expect(result.x == 0)
        #expect(result.y == 0)
        #expect(result.z == 0)
        #expect(result.w == 0)
    }
    
    @Test
    func sign_allPositives() {
        let sut = Vector(x: 1, y: 1, z: 1, w: 1)
        
        let result = sut.sign
        
        #expect(result.x == 1)
        #expect(result.y == 1)
        #expect(result.z == 1)
        #expect(result.w == 1)
    }
    
    @Test
    func sign_allNegatives() {
        let sut = Vector(x: -1, y: -2, z: -3, w: -4)
        
        let result = sut.sign
        
        #expect(result.x == -1)
        #expect(result.y == -1)
        #expect(result.z == -1)
        #expect(result.w == -1)
    }
    
    @Test
    func negate() {
        let sut = Vector(x: 0, y: -1, z: 2, w: -3)
        
        let result = -sut
        
        #expect(result.x == 0)
        #expect(result.y == 1)
        #expect(result.z == -2)
        #expect(result.w == 3)
    }
}

// MARK: VectorDivisible Conformance
extension SIMD4_DoubleTests {
    @Test
    func divide() {
        let vec1 = Vector(x: 0, y: 1, z: -2, w: 3)
        let vec2 = Vector(x: 1, y: 2, z: 3, w: -4)
        
        let result = vec1 / vec2
        
        #expect(result.x == 0.0)
        #expect(result.y == 0.5)
        #expect(result.z == -0.6666666666666666)
        #expect(result.w == -0.75)
    }
    
    @Test
    func divide_inPlace() {
        var vec1 = Vector(x: 0, y: 1, z: -2, w: 3)
        let vec2 = Vector(x: 1, y: 2, z: 3, w: -4)
        
        vec1 /= vec2
        
        #expect(vec1.x == 0.0)
        #expect(vec1.y == 0.5)
        #expect(vec1.z == -0.6666666666666666)
        #expect(vec1.w == -0.75)
    }
    
    @Test
    func divide_withScalarOnRHS() {
        let vec1 = Vector(x: 0, y: 1, z: -2, w: 3)
        let num = 5.0
        
        let result = vec1 / num
        
        #expect(result.x == 0.0)
        #expect(result.y == 0.2)
        #expect(result.z == -0.4)
        #expect(result.w == 0.6)
    }
    
    @Test
    func divide_withScalarOnRHS_inPlace() {
        var vec1 = Vector(x: 0, y: 1, z: -2, w: 3)
        let num = 5.0
        
        vec1 /= num
        
        #expect(vec1.x == 0.0)
        #expect(vec1.y == 0.2)
        #expect(vec1.z == -0.4)
        #expect(vec1.w == 0.6)
    }
    
    @Test
    func divide_withScalarOnLHS() {
        let num = 5.0
        let vec1 = Vector(x: 1, y: 2, z: -3, w: 4.5)
        
        let result = num / vec1
        
        #expect(result.x == 5.0)
        #expect(result.y == 2.5)
        #expect(result.z == -1.6666666666666667)
        #expect(result.w == 1.1111111111111112)
    }
}

// MARK: VectorFloatingPoint Conformance

extension SIMD4_DoubleTests {
    @Test
    func addingProduct_vectorVector() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        let vec3 = Vector(x: 13, y: -9, z: 2, w: 5)
        
        let result = vec1.addingProduct(vec2, vec3)
        
        #expect(result.x == 64)
        #expect(result.y == -52)
        #expect(result.z == -11)
        #expect(result.w == 44)
    }
    
    @Test
    func addingProduct_vectorScalar() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        let num = 5.0
        
        let result = vec1.addingProduct(vec2, num)
        
        #expect(result.x == 24)
        #expect(result.y == 32)
        #expect(result.z == -32)
        #expect(result.w == 44)
    }
    
    @Test
    func addingProduct_scalarVector() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let num = 5.0
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        
        let result = vec1.addingProduct(num, vec2)
        
        #expect(result.x == 24)
        #expect(result.y == 32)
        #expect(result.z == -32)
        #expect(result.w == 44)
    }
    
    @Test
    func rounded_withRoundingRule() {
        let sut = Vector(x: 0, y: 1.2, z: -2.5, w: 3.6)
        
        let result = sut.rounded(.toNearestOrEven)
        
        #expect(result.x == 0.0)
        #expect(result.y == 1.0)
        #expect(result.z == -2.0)
        #expect(result.w == 4.0)
    }
    
    @Test
    func rounded() {
        let sut = Vector(x: 0, y: 1.2, z: -2.5, w: 3.6)
        
        let result = sut.rounded()
        
        #expect(result.x == 0.0)
        #expect(result.y == 1.0)
        #expect(result.z == -3.0)
        #expect(result.w == 4.0)
    }
    
    @Test
    func ceil() {
        let sut = Vector(x: 0, y: 1.2, z: -2.5, w: 3.6)
        
        let result = sut.ceil()
        
        #expect(result.x == 0.0)
        #expect(result.y == 2.0)
        #expect(result.z == -2.0)
        #expect(result.w == 4.0)
    }
    
    @Test
    func floor() {
        let sut = Vector(x: 0, y: 1.2, z: -2.5, w: 3.6)
        
        let result = sut.floor()
        
        #expect(result.x == 0.0)
        #expect(result.y == 1.0)
        #expect(result.z == -3.0)
        #expect(result.w == 3.0)
    }
    
    @Test
    func modulo() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 5, y: 6, z: -7, w: 8)
        
        let result = vec1 % vec2
        
        #expect(result.x == -1)
        #expect(result.y == 2.0)
        #expect(result.z == 3.0)
        #expect(result.w == 4.0)
    }
    
    @Test
    func modulo_withScalar() {
        let vec1 = Vector(x: -1, y: 2, z: 3, w: 4)
        let num = 3.0
        
        let result = vec1 % num
        
        #expect(result.x == -1)
        #expect(result.y == 2.0)
        #expect(result.z == 0.0)
        #expect(result.w == 1.0)
    }
}

// MARK: Vector4FloatingPoint Conformance

extension SIMD4_DoubleTests {
    @Test
    func initWithBinaryInteger() {
        let vec = Vector4i(x: 1, y: 2, z: 3, w: 4)
        
        let result = Vector(vec)
        
        #expect(result.x == 1.0)
        #expect(result.y == 2.0)
        #expect(result.z == 3.0)
        #expect(result.w == 4.0)
    }
}

// MARK: SignedDistanceMeasurableType Conformance

extension SIMD4_DoubleTests {
    @Test
    func signedDistanceTo() {
        let vec1 = Vector(x: 1, y: 2, z: 3, w: 4)
        let vec2 = Vector(x: 17, y: 19, z: 23, w: 27)
        
        let result = vec1.signedDistance(to: vec2)
        
        #expect(result == 38.39270764090493)
    }
}

// MARK: VectorReal Conformance

extension SIMD4_DoubleTests {
    @Test
    func powFactor_double() {
        let vec = Vector(x: 2, y: 3, z: 5, w: 7)
        
        let result = Vector.pow(vec, 6.0)
        
        #expect(result.x == 64.0)
        #expect(result.y == 729.0)
        #expect(result.z == 15625.0)
        #expect(result.w == 117649.0)
    }
    
    @Test
    func powFactor_double_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5, w: -7)
        
        let result = Vector.pow(vec, 6.0)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
        #expect(result.w.isNaN)
    }
    
    @Test
    func powFactor_integer() {
        let vec = Vector(x: 2, y: 3, z: 5, w: 7)
        
        let result = Vector.pow(vec, 6)
        
        #expect(result.x == 64.0)
        #expect(result.y == 729.0)
        #expect(result.z == 15625.0)
        #expect(result.w == 117649.0)
    }
    
    @Test
    func powFactor_integer_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5, w: -7)
        
        let result = Vector.pow(vec, 6)
        
        #expect(result.x == 64.0)
        #expect(result.y == 729.0)
        #expect(result.z == 15625.0)
        #expect(result.w == 117649.0)
    }
    
    @Test
    func powVector() {
        let vec = Vector(x: 2, y: 3, z: 5, w: 6)
        let power = Vector(x: 7, y: 8, z: 9, w: 10)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x == 128.0)
        #expect(result.y == 6561.0)
        #expect(result.z == 1953125.0)
        #expect(result.w == 60466176.0)
    }
    
    @Test
    func powVector_negativeBase() {
        let vec = Vector(x: -2, y: -3, z: -5, w: -6)
        let power = Vector(x: 7, y: 8, z: 9, w: 10)
        
        let result = Vector.pow(vec, power)
        
        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
        #expect(result.w.isNaN)
    }
}

#endif // #if canImport(simd)
#endif // #if ENABLE_SIMD
