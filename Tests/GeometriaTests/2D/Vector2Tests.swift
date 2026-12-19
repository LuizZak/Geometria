import Foundation
import Testing
import Geometria
import TestCommons

struct Vector2Tests {
    let accuracy: Double = 1.0e-15

    typealias Vector = Vector2<Int>

    @Test
    func codable() throws {
        let sut = Vector(x: 0, y: 1)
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
        #expect(Vector2<Int>(x: 0, y: 1).description == "Vector2<Int>(x: 0, y: 1)")
        #expect(Vector2<Double>(x: 0, y: 1).description == "Vector2<Double>(x: 0.0, y: 1.0)")
    }

    @Test
    func testInit() {
        let sut = Vector(x: 0, y: 1)

        #expect(sut.x == 0)
        #expect(sut.y == 1)
    }

    @Test
    func initRepeating() {
        let sut = Vector(repeating: 1)

        #expect(sut.x == 1)
        #expect(sut.y == 1)
    }

    @Test
    func initWithTuple() {
        let sut = Vector((1, 2))

        #expect(sut.x == 1)
        #expect(sut.y == 2)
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
        let vec1 = Vector2i(x: 2, y: -3)
        let vec2 = Vector2i(x: -1, y: 4)

        #expect(Vector2i.pointwiseMin(vec1, vec2) == Vector2i(x: -1, y: -3))
    }

    @Test
    func pointwiseMax() {
        let vec1 = Vector2i(x: 2, y: -3)
        let vec2 = Vector2i(x: -1, y: 4)

        #expect(Vector2i.pointwiseMax(vec1, vec2) == Vector2i(x: 2, y: 4))
    }

    @Test
    func greaterThan() {
        #expect(Vector(x: 1, y: 1) > Vector(x: 0, y: 0))
        #expect(!(Vector(x: 0, y: 1) > Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 1, y: 0) > Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: 0) > Vector(x: 0, y: 0)))
        #expect(!(Vector(x: -1, y: 0) > Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: -1) > Vector(x: 0, y: 0)))
        #expect(!(Vector(x: -1, y: -1) > Vector(x: 0, y: 0)))
    }

    @Test
    func greaterThanOrEqualTo() {
        #expect(Vector(x: 1, y: 1) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: 1) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 1, y: 0) >= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: 0) >= Vector(x: 0, y: 0))
        #expect(!(Vector(x: -1, y: 0) >= Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: -1) >= Vector(x: 0, y: 0)))
        #expect(!(Vector(x: -1, y: -1) >= Vector(x: 0, y: 0)))
    }

    @Test
    func lessThan() {
        #expect(!(Vector(x: 1, y: 1) < Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: 1) < Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 1, y: 0) < Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: 0) < Vector(x: 0, y: 0)))
        #expect(!(Vector(x: -1, y: 0) < Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: -1) < Vector(x: 0, y: 0)))
        #expect(Vector(x: -1, y: -1) < Vector(x: 0, y: 0))
    }

    @Test
    func lessThanOrEqualTo() {
        #expect(!(Vector(x: 1, y: 1) <= Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 0, y: 1) <= Vector(x: 0, y: 0)))
        #expect(!(Vector(x: 1, y: 0) <= Vector(x: 0, y: 0)))
        #expect(Vector(x: 0, y: 0) <= Vector(x: 0, y: 0))
        #expect(Vector(x: -1, y: 0) <= Vector(x: 0, y: 0))
        #expect(Vector(x: 0, y: -1) <= Vector(x: 0, y: 0))
        #expect(Vector(x: -1, y: -1) <= Vector(x: 0, y: 0))
    }

    @Test
    func nonZeroScalarCount() {
        let vec0 = Vector(x: 0, y:  0)
        let vec1 = Vector(x: 1, y:  0)
        let vec2 = Vector(x: 1, y: -1)

        #expect(vec0.nonZeroScalarCount == 0)
        #expect(vec1.nonZeroScalarCount == 1)
        #expect(vec2.nonZeroScalarCount == 2)
    }

    @Test
    func addition() {
        #expect(Vector(x: 1, y: 2) + Vector(x: 3, y: 4) == Vector(x: 4, y: 6))
        #expect(Vector2D(x: 1, y: 2) + Vector2D(x: 3, y: 4) == Vector2D(x: 4, y: 6))
        #expect(Vector2F(x: 1, y: 2) + Vector2F(x: 3, y: 4) == Vector2F(x: 4, y: 6))
    }

    @Test
    func addition_isCommutative() {
        #expect(Vector(x: 1, y: 2) + Vector(x: 3, y: 4) == Vector(x: 3, y: 4) + Vector(x: 1, y: 2))
    }

    @Test
    func addition_withScalar() {
        #expect(Vector(x: 1, y: 2) + 3 == Vector(x: 4, y: 5))
        #expect(Vector2D(x: 1, y: 2) + 3 == Vector2D(x: 4, y: 5))
        #expect(Vector2F(x: 1, y: 2) + 3 == Vector2F(x: 4, y: 5))
    }

    @Test
    func subtraction() {
        #expect(Vector(x: 1, y: 2) - Vector(x: 3, y: 5) == Vector(x: -2, y: -3))
        #expect(Vector2D(x: 1, y: 2) - Vector2D(x: 3, y: 5) == Vector2D(x: -2, y: -3))
        #expect(Vector2F(x: 1, y: 2) - Vector2F(x: 3, y: 5) == Vector2F(x: -2, y: -3))
    }

    @Test
    func subtraction_withScalar() {
        #expect(Vector(x: 1, y: 2) - 3 == Vector(x: -2, y: -1))
        #expect(Vector2D(x: 1, y: 2) - 3 == Vector2D(x: -2, y: -1))
        #expect(Vector2F(x: 1, y: 2) - 3 == Vector2F(x: -2, y: -1))
    }

    @Test
    func multiplication() {
        #expect(Vector(x: 1, y: 2) * Vector(x: 3, y: 4) == Vector(x: 3, y: 8))
        #expect(Vector2D(x: 1, y: 2) * Vector2D(x: 3, y: 4) == Vector2D(x: 3, y: 8))
        #expect(Vector2F(x: 1, y: 2) * Vector2F(x: 3, y: 4) == Vector2F(x: 3, y: 8))
    }

    @Test
    func multiplication_isCommutative() {
        #expect(Vector2D(x: 1, y: 2) * Vector2D(x: 3, y: 4) == Vector2D(x: 3, y: 4) * Vector2D(x: 1, y: 2))
    }

    @Test
    func multiplication_withScalar() {
        #expect(Vector(x: 1, y: 2) * 3 == Vector(x: 3, y: 6))
        #expect(3 * Vector(x: 1, y: 2) == Vector(x: 3, y: 6))
        #expect(Vector2D(x: 1, y: 2) * 3 == Vector2D(x: 3, y: 6))
        #expect(3 * Vector2D(x: 1, y: 2) == Vector2D(x: 3, y: 6))
        #expect(Vector2F(x: 1, y: 2) * 3 == Vector2F(x: 3, y: 6))
        #expect(3 * Vector2F(x: 1, y: 2) == Vector2F(x: 3, y: 6))
    }

    @Test
    func multiplication_withScalar_isCommutative() {
        #expect(Vector2D(x: 1, y: 2) * 3 == 3 * Vector2D(x: 1, y: 2))
    }

    @Test
    func division() {
        #expect(Vector(x: 3, y: 5) / Vector(x: 2, y: 3) == Vector(x: 1, y: 1))
        #expect(Vector2D(x: 3, y: 5) / Vector2D(x: 2, y: 3) == Vector2D(x: 1.5, y: 1.6666666666666667))
        #expect(Vector2F(x: 3, y: 5) / Vector2F(x: 2, y: 3) == Vector2F(x: 1.5, y: 1.6666666))
    }

    @Test
    func division_withScalarOnRHS() {
        #expect(Vector(x: 1, y: 4) / 3 == Vector(x: 0, y: 1))
        #expect(Vector2D(x: 1, y: 2) / 3 == Vector2D(x: 0.3333333333333333, y: 0.6666666666666666))
        #expect(Vector2F(x: 1, y: 2) / 3 == Vector2F(x: 0.33333334, y: 0.6666667))
    }

    @Test
    func division_withScalarOnLHS() {
        #expect(3 / Vector(x: 4, y: 2) == Vector(x: 0, y: 1))
        #expect(3 / Vector2D(x: 1, y: 2) == Vector2D(x: 3.0, y: 1.5))
        #expect(3 / Vector2F(x: 1, y: 2) == Vector2F(x: 3.0, y: 1.5))
    }

    @Test
    func absolute() {
        let vec = Vector2D(x: -1, y: -2)

        #expect(vec.absolute == Vector2D(x: 1, y: 2))
    }

    @Test
    func absolute_mixedPositiveNegative() {
        let vec = Vector2D(x: -1, y: 2)

        #expect(vec.absolute == Vector2D(x: 1, y: 2))
    }

    @Test
    func absolute_positive() {
        let vec = Vector2D(x: 1, y: 2)

        #expect(vec.absolute == Vector2D(x: 1, y: 2))
    }

    @Test
    func sign() {
        #expect(Vector2D(x: 0.0, y: 0.0).sign == .init(x: 0.0, y: 0.0))
        #expect(Vector2D(x: -0.0, y: -0.0).sign == .init(x: 0.0, y: 0.0))
        #expect(Vector2D(x: -1.0, y: 1.0).sign == .init(x: -1.0, y: 1.0))
        #expect(Vector2D(x: 5.0, y: -4.0).sign == .init(x: 1.0, y: -1.0))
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
    func addingProduct() {
        let a = Vector2D(x: 0.5, y: 0.6)
        let b = Vector2D(x: 1, y: 2)
        let c = Vector2D(x: 3, y: 5)

        let result = a.addingProduct(b, c)

        #expect(result.x == 3.5)
        #expect(result.y == 10.6)
    }

    @Test
    func addingProductScalarVector() {
        let a = Vector2D(x: 0.5, y: 0.6)
        let b = 2.0
        let c = Vector2D(x: 3, y: 5)

        let result = a.addingProduct(b, c)

        #expect(result.x == 6.5)
        #expect(result.y == 10.6)
    }

    @Test
    func addingProductVectorScalar() {
        let a = Vector2D(x: 0.5, y: 0.6)
        let b = Vector2D(x: 1, y: 2)
        let c = 2.0

        let result = a.addingProduct(b, c)

        #expect(result.x == 2.5)
        #expect(result.y == 4.6)
    }

    @Test
    func roundedWithRoundingRule() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(vec.rounded(.up) == Vector2D(x: 1, y: 2))
        #expect(vec.rounded(.down) == Vector2D(x: 0, y: 1))
        #expect(vec.rounded(.toNearestOrAwayFromZero) == Vector2D(x: 1, y: 2))
        #expect(vec.rounded(.toNearestOrEven) == Vector2D(x: 0, y: 2))
        #expect(vec.rounded(.towardZero) == Vector2D(x: 0, y: 1))
        #expect(vec.rounded(.awayFromZero) == Vector2D(x: 1, y: 2))
    }

    @Test
    func rounded() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(vec.rounded() == Vector2D(x: 1, y: 2))
    }

    @Test
    func floor() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(vec.floor() == Vector2D(x: 0, y: 1))
    }

    @Test
    func ceil() {
        let vec = Vector2D(x: 0.5, y: 1.6)

        #expect(vec.ceil() == Vector2D(x: 1, y: 2))
    }

    @Test
    func moduloOperator_vector() {
        let vec = Vector2D(x: 3, y: 10)
        let mod = Vector2D(x: 4, y: 3)

        let result = vec % mod

        #expect(result.x == 3)
        #expect(result.y == 1)
    }

    @Test
    func moduloOperator_scalar() {
        let vec = Vector2D(x: 3, y: 10)
        let mod = 4.0

        let result = vec % mod

        #expect(result.x == 3)
        #expect(result.y == 2)
    }

    @Test
    func floatingPointInitWithBinaryInteger() {
        let vecInt = Vector2<Int>(x: 1, y: 2)

        let vec = Vector2<Float>(vecInt)

        #expect(vec.x == 1)
        #expect(vec.y == 2)
    }

    @Test
    func length() {
        #expect(Vector2(x: 3, y: 2).length == 3.605551275463989)
    }

    @Test
    func distanceTo() {
        let v1 = Vector2D(x: 10, y: 20)
        let v2 = Vector2D(x: 30, y: 40)

        #expect(abs(v1.distance(to: v2) - 28.284271247461902) <= accuracy)
    }

    @Test
    func distanceTo_zeroDistance() {
        let vec = Vector2D(x: 10, y: 20)

        #expect(vec.distance(to: vec) == 0.0)
    }

    @Test
    func signedDistanceTo() {
        let vec = Vector2D(x: -2, y: 3)

        #expect(vec.signedDistance(to: vec) == 0.0)
        #expect(vec.signedDistance(to: .init(x: 2, y: 5)) == 4.47213595499958)
    }

    @Test
    func powFactor_double() {
        let vec = Vector2D(x: 2, y: 3)

        let result = Vector2D.pow(vec, 5.0)

        #expect(result.x == 32)
        #expect(result.y == 243)
    }

    @Test
    func powFactor_double_negativeBase() {
        let vec = Vector2D(x: -1, y: -2)

        let result = Vector2D.pow(vec, 3.0)

        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
    }

    @Test
    func powFactor_integer() {
        let vec = Vector2D(x: 2, y: 3)

        let result = Vector2D.pow(vec, 5)

        #expect(result.x == 32)
        #expect(result.y == 243)
    }

    @Test
    func powFactor_integer_negativeBase() {
        let vec = Vector2D(x: -1, y: -2)

        let result = Vector2D.pow(vec, 3)

        #expect(result.x == -1)
        #expect(result.y == -8)
    }

    @Test
    func powVector() {
        let vec = Vector2D(x: 2, y: 3)
        let power = Vector2D(x: 5, y: 6)

        let result = Vector2D.pow(vec, power)

        #expect(result.x == 32)
        #expect(result.y == 729)
    }

    @Test
    func powVector_negativeBase() {
        let vec = Vector2D(x: -2, y: -3)
        let power = Vector2D(x: 5, y: 6)

        let result = Vector2D.pow(vec, power)

        #expect(result.x.isNaN)
        #expect(result.y.isNaN)
    }

    @Test
    func angle() {
        let vec = Vector2D(x: -10, y: 10)

        #expect(vec.angle == .pi * (3.0 / 4.0))
    }

    @Test
    func rotatedBy() {
        let vec = Vector2D(x: 5, y: 0)

        let result = vec.rotated(by: .pi / 2.0)

        #expect(abs(result.x - 0) <= 0.0000000001)
        #expect(abs(result.y - 5) <= 0.0000000001)
    }

    @Test
    func rotateBy() {
        var vec = Vector2D(x: 5, y: 0)

        vec.rotate(by: .pi / 2.0)

        #expect(abs(vec.x - 0) <= 0.0000000001)
        #expect(abs(vec.y - 5) <= 0.0000000001)
    }

    @Test
    func rotatedByAround() {
        let vec = Vector2D(x: 5, y: 0)

        let result = vec.rotated(by: .pi / 2.0, around: Vector2D(x: 5, y: 5))

        #expect(abs(result.x - 10) <= 0.0000000001)
        #expect(abs(result.y - 5) <= 0.0000000001)
    }

    @Test
    func normalize() {
        var vec = Vector2D(x: -10, y: 20)

        vec.normalize()

        assertEqual(vec, Vector2D(x: -0.4472135954999579, y: 0.8944271909999159),
                    accuracy: accuracy)
    }

    @Test
    func normalize_zero() {
        var vec = Vector2D(x: 0, y: 0)

        vec.normalize()

        #expect(vec == .zero)
    }

    @Test
    func normalized() {
        let vec = Vector2D(x: -10, y: 20)

        assertEqual(vec.normalized(), Vector2D(x: -0.4472135954999579, y: 0.8944271909999159),
                    accuracy: accuracy)
    }

    @Test
    func normalized_zero() {
        let vec = Vector2D(x: 0, y: 0)

        #expect(vec.normalized() == .zero)
    }

    @Test
    func matrix_identity() {
        let matrix = Vector2D.matrix()

        assertEqual(matrix.column1, [1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, 1.0, 0.0], accuracy: accuracy)
    }

    @Test
    func matrix_translate() {
        let matrix = Vector2D.matrix(translate: Vector2D(x: 10, y: -20))

        assertEqual(matrix.column1, [1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, 1.0, -20.0], accuracy: accuracy)
    }

    @Test
    func matrix_scale() {
        let matrix = Vector2D.matrix(scale: Vector2D(x: 10, y: -20))

        assertEqual(matrix.column1, [10.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -20.0, 0.0], accuracy: accuracy)
    }

    @Test
    func matrix_rotate() {
        let matrix = Vector2D.matrix(rotate: Angle.pi)

        assertEqual(matrix.column1, [-1.0, 0.0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0, -1.0, 0.0], accuracy: accuracy)
    }

    @Test
    func matrix_scalePrecedesRotation() {
        let matrix = Vector2D.matrix(
            scale: Vector2D(x: 0.5, y: 0.75),
            rotate: Angle.pi
        )

        assertEqual(matrix.column1, [-0.5, 0, 0.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -0.75, 0.0], accuracy: accuracy)
    }

    @Test
    func matrix_rotationPrecedesTranslation() {
        let matrix = Vector2D.matrix(
            rotate: Angle.pi,
            translate: Vector2D(x: 10, y: -20)
        )

        assertEqual(matrix.column1, [-1.0, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -1.0, -20.0], accuracy: accuracy)
    }

    @Test
    func matrix_scaleRotateTranslate() {
        let matrix = Vector2D.matrix(
            scale: Vector2D(x: 0.5, y: 0.75),
            rotate: Angle.pi,
            translate: Vector2D(x: 10, y: -20)
        )

        assertEqual(matrix.column1, [-0.5, 0.0, 10.0], accuracy: accuracy)
        assertEqual(matrix.column2, [0.0, -0.75, -20.0], accuracy: accuracy)
    }

    @Test
    func multiplyMatrix() {
        let matrix = Matrix3x2D(m11: 2, m12: 3, m21: 4, m22: 5, m31: 6, m32: 7)
        let vec = Vector2D(x: 1, y: 2)

        assertEqual(vec * matrix, Vector2D(x: 16.0, y: 20.0), accuracy: accuracy)
    }

    @Test
    func multiplyMatrix_inPlace() {
        let matrix = Matrix3x2D.translation(x: 10, y: 20)
        var vec = Vector2D(x: 1, y: 2)

        vec *= matrix

        #expect(vec == Vector2D(x: 11.0, y: 22.0))
    }
}
