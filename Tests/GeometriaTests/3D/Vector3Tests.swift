import Foundation
import Testing
import Geometria
import TestCommons

struct Vector3Tests {
    let accuracy: Double = 1.0e-15

    typealias Vector = Vector3<Int>

    @Test
    func codable() throws {
        let sut = Vector(x: 0, y: 1, z: 2)
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(Vector.self, from: data)

        #expect(sut == result)
    }

    @Test
    func zero() {
        #expect(Vector.zero.x == 0)
        #expect(Vector.zero.y == 0)
    }

    @Test
    func one() {
        #expect(Vector.one.x == 1)
        #expect(Vector.one.y == 1)
    }

    @Test
    func description() {
        #expect(Vector3<Int>(x: 0, y: 1, z: 2).description == "Vector3<Int>(x: 0, y: 1, z: 2)")
        #expect(Vector3<Double>(x: 0, y: 1, z: 2).description == "Vector3<Double>(x: 0.0, y: 1.0, z: 2.0)")
    }

    @Test
    func testInit() {
        let sut = Vector(x: 0, y: 1, z: 2)

        #expect(sut.x == 0)
        #expect(sut.y == 1)
        #expect(sut.z == 2)
    }

    @Test
    func initWithVector() {
        struct TestVec3: Vector3Type {
            typealias TakeDimensions = Vector3D.TakeDimensions
            typealias Scalar = Double

            var x: Double
            var y: Double
            var z: Double

            init(x: Double, y: Double, z: Double) {
                (self.x, self.y, self.z) = (x, y, z)
            }

            init(repeating scalar: Double) {
                (x, y, z) = (scalar, scalar, scalar)
            }
        }

        let testVec = TestVec3(x: 1, y: 2, z: 3)
        let sut = Vector3D(testVec)

        #expect(sut.x == 1)
        #expect(sut.y == 2)
        #expect(sut.z == 3)
    }

    @Test
    func initRepeating() {
        let sut = Vector(repeating: 1)

        #expect(sut.x == 1)
        #expect(sut.y == 1)
        #expect(sut.z == 1)
    }

    @Test
    func initWithTuple() {
        let sut = Vector((1, 2, 3))

        #expect(sut.x == 1)
        #expect(sut.y == 2)
        #expect(sut.z == 3)
    }

    @Test
    func equatable() {
        #expect(Vector(x: 0, y: 1, z: 2) == Vector(x: 0, y: 1, z: 2))
        #expect(Vector(x: 1, y: 1, z: 2) != Vector(x: 0, y: 1, z: 2))
        #expect(Vector(x: 1, y: 0, z: 2) != Vector(x: 0, y: 1, z: 2))
        #expect(Vector(x: 0, y: 0, z: 2) != Vector(x: 0, y: 1, z: 2))
        #expect(Vector(x: 0, y: 1, z: 0) != Vector(x: 0, y: 1, z: 2))
    }

    @Test
    func hashable() {
        #expect(Vector(x: 0, y: 1, z: 2).hashValue == Vector(x: 0, y: 1, z: 2).hashValue)
        #expect(Vector(x: 1, y: 1, z: 2).hashValue != Vector(x: 0, y: 1, z: 2).hashValue)
        #expect(Vector(x: 1, y: 0, z: 2).hashValue != Vector(x: 0, y: 1, z: 2).hashValue)
        #expect(Vector(x: 0, y: 0, z: 2).hashValue != Vector(x: 0, y: 1, z: 2).hashValue)
        #expect(Vector(x: 0, y: 1, z: 0).hashValue != Vector(x: 0, y: 1, z: 2).hashValue)
    }

    @Test
    func pointwiseMin() {
        let vec1 = Vector3i(x: 2, y: -3, z: 5)
        let vec2 = Vector3i(x: -1, y: 4, z: -6)

        #expect(Vector3i.pointwiseMin(vec1, vec2) == Vector3i(x: -1, y: -3, z: -6))
    }

    @Test
    func pointwiseMax() {
        let vec1 = Vector3i(x: 2, y: -3, z: 5)
        let vec2 = Vector3i(x: -1, y: 4, z: -6)

        #expect(Vector3i.pointwiseMax(vec1, vec2) == Vector3i(x: 2, y: 4, z: 5))
    }

    @Test
    func greaterThan() {
        #expect(Vector(x: 1, y: 1, z: 1) > Vector(x: 0, y: 0, z: 0))
        #expect(!(Vector(x: 0, y: 1, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 1, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: -1, y: 0, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: -1, z: 0) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 0, z: -1) > Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: -1, y: -1, z: -1) > Vector(x: 0, y: 0, z: 0)))
    }

    @Test
    func greaterThanOrEqualTo() {
        #expect(Vector(x: 1, y: 1, z: 1) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 1, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 1, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 1, y: 1, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0))
        #expect(!(Vector(x: -1, y: 0, z: 0) >= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: -1, z: 0) >= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 0, z: -1) >= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: -1, y: -1, z: -1) >= Vector(x: 0, y: 0, z: 0)))
    }

    @Test
    func lessThan() {
        #expect(!(Vector(x: 1, y: 1, z: 1) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 1, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 1, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: -1, y: 0, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: -1, z: 0) < Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 0, z: -1) < Vector(x: 0, y: 0, z: 0)))
        #expect(Vector(x: -1, y: -1, z: -1) < Vector(x: 0, y: 0, z: 0))
    }

    @Test
    func lessThanOrEqualTo() {
        #expect(!(Vector(x: 1, y: 1, z: 1) <= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 0, y: 1, z: 0) <= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0)))
        #expect(!(Vector(x: 1, y: 1, z: 0) <= Vector(x: 0, y: 0, z: 0)))
        #expect(Vector(x: 0, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: -1, y: 0, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: -1, z: 0) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: 0, y: 0, z: -1) <= Vector(x: 0, y: 0, z: 0))
        #expect(Vector(x: -1, y: -1, z: -1) <= Vector(x: 0, y: 0, z: 0))
    }

    @Test
    func nonZeroScalarCount() {
        let vec0 = Vector(x:  0, y:  0, z:  0)
        let vec1 = Vector(x:  1, y:  0, z:  0)
        let vec2 = Vector(x:  1, y: -1, z:  0)
        let vec3 = Vector(x: -1, y:  1, z: -1)

        #expect(vec0.nonZeroScalarCount == 0)
        #expect(vec1.nonZeroScalarCount == 1)
        #expect(vec2.nonZeroScalarCount == 2)
        #expect(vec3.nonZeroScalarCount == 3)
    }

    @Test
    func addition() {
        #expect(Vector(x: 1, y: 2, z: 3) + Vector(x: 4, y: 5, z: 6) == Vector(x: 5, y: 7, z: 9))
        #expect(Vector3D(x: 1, y: 2, z: 3) + Vector3D(x: 4, y: 5, z: 6) == Vector3D(x: 5, y: 7, z: 9))
        #expect(Vector3F(x: 1, y: 2, z: 3) + Vector3F(x: 4, y: 5, z: 6) == Vector3F(x: 5, y: 7, z: 9))
    }

    @Test
    func addition_isCommutative() {
        #expect(Vector3D(x: 1, y: 2, z: 3) + Vector3D(x: 4, y: 5, z: 6) == Vector3D(x: 4, y: 5, z: 6) + Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func addition_withScalar() {
        #expect(Vector(x: 1, y: 2, z: 3) + 4 == Vector(x: 5, y: 6, z: 7))
        #expect(Vector3D(x: 1, y: 2, z: 3) + 4 == Vector3D(x: 5, y: 6, z: 7))
        #expect(Vector3F(x: 1, y: 2, z: 3) + 4 == Vector3F(x: 5, y: 6, z: 7))
    }

    @Test
    func subtraction() {
        #expect(Vector(x: 1, y: 2, z: 3) - Vector(x: 5, y: 7, z: 11) == Vector(x: -4, y: -5, z: -8))
        #expect(Vector3D(x: 1, y: 2, z: 3) - Vector3D(x: 5, y: 7, z: 11) == Vector3D(x: -4, y: -5, z: -8))
        #expect(Vector3F(x: 1, y: 2, z: 3) - Vector3F(x: 5, y: 7, z: 11) == Vector3F(x: -4, y: -5, z: -8))
    }

    @Test
    func subtraction_withScalar() {
        #expect(Vector(x: 1, y: 2, z: 3) - 5 == Vector(x: -4, y: -3, z: -2))
        #expect(Vector3D(x: 1, y: 2, z: 3) - 5 == Vector3D(x: -4, y: -3, z: -2))
        #expect(Vector3F(x: 1, y: 2, z: 3) - 5 == Vector3F(x: -4, y: -3, z: -2))
    }

    @Test
    func multiplication() {
        #expect(Vector(x: 1, y: 2, z: 3) * Vector(x: 4, y: 5, z: 6) == Vector(x: 4, y: 10, z: 18))
        #expect(Vector3D(x: 1, y: 2, z: 3) * Vector3D(x: 4, y: 5, z: 6) == Vector3D(x: 4, y: 10, z: 18))
        #expect(Vector3F(x: 1, y: 2, z: 3) * Vector3F(x: 4, y: 5, z: 6) == Vector3F(x: 4, y: 10, z: 18))
    }

    @Test
    func multiplication_isCommutative() {
        #expect(Vector3D(x: 1, y: 2, z: 3) * Vector3D(x: 4, y: 5, z: 6) == Vector3D(x: 4, y: 5, z: 6) * Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func multiplication_withScalar() {
        #expect(Vector(x: 1, y: 2, z: 3) * 4 == Vector(x: 4, y: 8, z: 12))
        #expect(4 * Vector(x: 1, y: 2, z: 3) == Vector(x: 4, y: 8, z: 12))
        #expect(Vector3D(x: 1, y: 2, z: 3) * 4 == Vector3D(x: 4, y: 8, z: 12))
        #expect(4 * Vector3D(x: 1, y: 2, z: 3) == Vector3D(x: 4, y: 8, z: 12))
        #expect(Vector3F(x: 1, y: 2, z: 3) * 4 == Vector3F(x: 4, y: 8, z: 12))
        #expect(4 * Vector3F(x: 1, y: 2, z: 3) == Vector3F(x: 4, y: 8, z: 12))
    }

    @Test
    func multiplication_withScalar_isCommutative() {
        #expect(Vector3D(x: 1, y: 2, z: 3) * 4 == 4 * Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func division() {
        #expect(Vector(x: 3, y: 5, z: 7) / Vector(x: 2, y: 3, z: 5) == Vector(x: 1, y: 1, z: 1))
        #expect(Vector3D(x: 3, y: 5, z: 7) / Vector3D(x: 2, y: 3, z: 5) == Vector3D(x: 1.5, y: 1.6666666666666667, z: 1.4))
        #expect(Vector3F(x: 3, y: 5, z: 7) / Vector3F(x: 2, y: 3, z: 5) == Vector3F(x: 1.5, y: 1.6666666, z: 1.4))
    }

    @Test
    func division_withScalarOnRHS() {
        #expect(Vector(x: 1, y: 4, z: 7) / 3 == Vector(x: 0, y: 1, z: 2))
        #expect(Vector3D(x: 1, y: 4, z: 7) / 3 == Vector3D(x: 0.3333333333333333, y: 1.3333333333333333, z: 2.3333333333333335))
        #expect(Vector3F(x: 1, y: 4, z: 7) / 3 == Vector3F(x: 0.33333334, y: 1.3333334, z: 2.3333333))
    }

    @Test
    func division_withScalarOnLHS() {
        #expect(3 / Vector(x: 1, y: 2, z: 7) == Vector(x: 3, y: 1, z: 0))
        #expect(3 / Vector3D(x: 3.0, y: 4, z: 7) == Vector3D(x: 1.0, y: 0.75, z: 0.42857142857142855))
        #expect(3 / Vector3F(x: 1.0, y: 4, z: 7) == Vector3F(x: 3.0, y: 0.75, z: 0.42857143))
    }

    @Test
    func absolute() {
        let vec = Vector3D(x: -1, y: -2, z: -3)

        #expect(vec.absolute == Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func absolute_mixedPositiveNegative() {
        let vec = Vector3D(x: -1, y: 2, z: 3)

        #expect(vec.absolute == Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func absolute_positive() {
        let vec = Vector3D(x: 1, y: 2, z: 3)

        #expect(vec.absolute == Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func sign() {
        #expect(Vector3D(x: 0.0, y: 0.0, z: 0.0).sign == .init(x: 0.0, y: 0.0, z: 0.0))
        #expect(Vector3D(x: -0.0, y: -0.0, z: -0.0).sign == .init(x: 0.0, y: 0.0, z: 0.0))
        #expect(Vector3D(x: -1.0, y: 1.0, z: -1.0).sign == .init(x: -1.0, y: 1.0, z: -1.0))
        #expect(Vector3D(x: 5.0, y: -4.0, z: 1.0).sign == .init(x: 1.0, y: -1.0, z: 1.0))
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
        let a = Vector3D(x: 0.5, y: 0.6, z: 0.7)
        let b = Vector3D(x: 1, y: 2, z: 3)
        let c = Vector3D(x: 5, y: 7, z: 11)

        let result = a.addingProduct(b, c)

        #expect(result.x == 5.5)
        #expect(result.y == 14.6)
        #expect(result.z == 33.7)
    }

    @Test
    func addingProductScalarVector() {
        let a = Vector3D(x: 0.5, y: 0.6, z: 0.7)
        let b = 2.0
        let c = Vector3D(x: 5, y: 7, z: 11)

        let result = a.addingProduct(b, c)

        #expect(result.x == 10.5)
        #expect(result.y == 14.6)
        #expect(result.z == 22.7)
    }

    @Test
    func addingProductVectorScalar() {
        let a = Vector3D(x: 0.5, y: 0.6, z: 0.7)
        let b = Vector3D(x: 1, y: 2, z: 3)
        let c = 2.0

        let result = a.addingProduct(b, c)

        #expect(result.x == 2.5)
        #expect(result.y == 4.6)
        #expect(result.z == 6.7)
    }

    @Test
    func roundedWithRoundingRule() {
        let vec = Vector3D(x: 0.5, y: 1.6, z: 3.1)

        #expect(vec.rounded(.up) == Vector3D(x: 1, y: 2, z: 4))
        #expect(vec.rounded(.down) == Vector3D(x: 0, y: 1, z: 3))
        #expect(vec.rounded(.toNearestOrAwayFromZero) == Vector3D(x: 1, y: 2, z: 3))
        #expect(vec.rounded(.toNearestOrEven) == Vector3D(x: 0, y: 2, z: 3))
        #expect(vec.rounded(.towardZero) == Vector3D(x: 0, y: 1, z: 3))
        #expect(vec.rounded(.awayFromZero) == Vector3D(x: 1, y: 2, z: 4))
    }

    @Test
    func rounded() {
        let vec = Vector3D(x: 0.5, y: 1.6, z: 3.1)

        #expect(vec.rounded() == Vector3D(x: 1, y: 2, z: 3))
    }

    @Test
    func floor() {
        let vec = Vector3D(x: 0.5, y: 1.6, z: 3.1)

        #expect(vec.floor() == Vector3D(x: 0, y: 1, z: 3))
    }

    @Test
    func ceil() {
        let vec = Vector3D(x: 0.5, y: 1.6, z: 3.1)

        #expect(vec.ceil() == Vector3D(x: 1, y: 2, z: 4))
    }

    @Test
    func moduloOperator_vector() {
        let vec = Vector3D(x: 3, y: 10, z: 7)
        let mod = Vector3D(x: 4, y: 3, z: 5)

        let result = vec % mod

        #expect(result.x == 3)
        #expect(result.y == 1)
        #expect(result.z == 2)
    }

    @Test
    func moduloOperator_scalar() {
        let vec = Vector3D(x: 3, y: 10, z: 7)
        let mod = 4.0

        let result = vec % mod

        #expect(result.x == 3)
        #expect(result.y == 2)
        #expect(result.z == 3)
    }

    @Test
    func floatingPointInitWithBinaryInteger() {
        let vecInt = Vector3<Int>(x: 1, y: 2, z: 3)

        let vec = Vector3<Float>(vecInt)

        #expect(vec.x == 1)
        #expect(vec.y == 2)
        #expect(vec.z == 3)
    }

    @Test
    func length() {
        #expect(abs(Vector3(x: 3, y: 2, z: 1).length - 3.7416573867739413) <= accuracy)
    }

    @Test
    func signedDistanceTo() {
        let vec = Vector3D(x: -2, y: 3, z: 1)

        #expect(vec.signedDistance(to: vec) == 0.0)
        #expect(vec.signedDistance(to: .init(x: 2, y: 5, z: 2)) == 4.58257569495584)
    }

    @Test
    func powFactor_double() {
        let vec = Vector3D(x: 2, y: 3, z: 5)

        let result = Vector3D.pow(vec, 6.0)

        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }

    @Test
    func powFactor_double_negativeBase() {
        let vec = Vector3D(x: -2, y: -3, z: -5)

        let result = Vector3D.pow(vec, 6.0)

        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
    }

    @Test
    func powFactor_integer() {
        let vec = Vector3D(x: 2, y: 3, z: 5)

        let result = Vector3D.pow(vec, 6)

        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }

    @Test
    func powFactor_integer_negativeBase() {
        let vec = Vector3D(x: -2, y: -3, z: -5)

        let result = Vector3D.pow(vec, 6)

        #expect(result.x == 64)
        #expect(result.y == 729)
        #expect(result.z == 15625)
    }

    @Test
    func powVector() {
        let vec = Vector3D(x: 2, y: 3, z: 5)
        let power = Vector3D(x: 6, y: 7, z: 8)

        let result = Vector3D.pow(vec, power)

        #expect(result.x == 64)
        #expect(result.y == 2187)
        #expect(result.z == 390625)
    }

    @Test
    func powVector_negativeBase() {
        let vec = Vector3D(x: -2, y: -3, z: -5)
        let power = Vector3D(x: 6, y: 7, z: 8)

        let result = Vector3D.pow(vec, power)

        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
        #expect(result.z.isNaN)
    }

    @Test
    func azimuth() {
        #expect(Vector3D(x: 1, y: 1, z: -1).azimuth == 0.7853981633974483)
        #expect(Vector3D(x: 1, y: 1, z: 0).azimuth == 0.7853981633974483)
        #expect(Vector3D(x: 1, y: 1, z: 1).azimuth == 0.7853981633974483)
    }

    @Test
    func elevation() {
        #expect(Vector3D(x: 0, y: 0, z: 1).elevation == Double.pi / 2)
        #expect(Vector3D(x: 0, y: 0, z: -1).elevation == -Double.pi / 2)
        #expect(Vector3D(x: -1, y: -1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector3D(x: 1, y: -1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector3D(x: 1, y: 1, z: 1).elevation == 0.6154797086703875)
        #expect(Vector3D(x: -1, y: 1, z: 1).elevation == 0.6154797086703875)
    }

    @Test
    func elevation_zeroZ() {
        #expect(Vector3D(x: -1, y: -1, z: 0).elevation == 0)
        #expect(Vector3D(x: 1, y: -1, z: 0).elevation == 0)
        #expect(Vector3D(x: 1, y: 1, z: 0).elevation == 0)
        #expect(Vector3D(x: -1, y: 1, z: 0).elevation == 0)
    }

    @Test
    func elevation_zeroLength() {
        #expect(Vector3D.zero.elevation == 0)
    }
}
