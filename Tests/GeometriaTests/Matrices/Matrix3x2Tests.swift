import Testing
import Geometria
import TestCommons

struct Matrix3x2Tests {
    typealias Matrix = Matrix3x2D

    @Test
    func identity() {
        #expect(Matrix.identity.m11 == 1)
        #expect(Matrix.identity.m12 == 0)
        #expect(Matrix.identity.m21 == 0)
        #expect(Matrix.identity.m22 == 1)
        #expect(Matrix.identity.m31 == 0)
        #expect(Matrix.identity.m32 == 0)
    }

    @Test
    func row1() {
        let sut = makeSut()

        #expect(sut.row1 == [1, 2])
    }

    @Test
    func row2() {
        let sut = makeSut()

        #expect(sut.row2 == [3, 4])
    }

    @Test
    func row3() {
        let sut = makeSut()

        #expect(sut.row3 == [5, 6])
    }

    @Test
    func column1() {
        let sut = makeSut()

        #expect(sut.column1 == [1, 3, 5])
    }

    @Test
    func column2() {
        let sut = makeSut()

        #expect(sut.column2 == [2, 4, 6])
    }

    @Test
    func translationVector() {
        let sut = makeSut()

        #expect(sut.translationVector == .init(x: 5, y: 6))
    }

    @Test
    func scaleVector() {
        let sut = makeSut()

        #expect(sut.scaleVector == .init(x: 1, y: 4))
    }

    @Test
    func isIdentity() {
        let sut = makeSut()

        #expect(!sut.isIdentity)
        #expect(Matrix.identity.isIdentity)
    }

    @Test
    func subscriptIndex() {
        let sut = makeSut()

        #expect(sut[index: 0] == sut.m11)
        #expect(sut[index: 1] == sut.m12)
        #expect(sut[index: 2] == sut.m21)
        #expect(sut[index: 3] == sut.m22)
        #expect(sut[index: 4] == sut.m31)
        #expect(sut[index: 5] == sut.m32)
    }

    @Test
    func subscriptRowColumn() {
        let sut = makeSut()

        #expect(sut[column: 0, row: 0] == sut.m11)
        #expect(sut[column: 1, row: 0] == sut.m12)
        #expect(sut[column: 0, row: 1] == sut.m21)
        #expect(sut[column: 1, row: 1] == sut.m22)
        #expect(sut[column: 0, row: 2] == sut.m31)
        #expect(sut[column: 1, row: 2] == sut.m32)
    }

    @Test
    func description() {
        let sut = makeSut()

        #expect(sut.description == "[M11:1.0 M12:2.0] [M21:3.0 M22:4.0] [M31:5.0 M32:6.0]")
    }

    @Test
    func initWithValue() {
        let sut = Matrix(value: 1)

        #expect(sut.m11 == 1)
        #expect(sut.m12 == 1)
        #expect(sut.m21 == 1)
        #expect(sut.m22 == 1)
        #expect(sut.m31 == 1)
        #expect(sut.m32 == 1)
    }

    @Test
    func initWithValues() {
        let sut = Matrix(values: [
            1, 2,
            3, 4,
            5, 6
        ])

        #expect(sut.m11 == 1)
        #expect(sut.m12 == 2)
        #expect(sut.m21 == 3)
        #expect(sut.m22 == 4)
        #expect(sut.m31 == 5)
        #expect(sut.m32 == 6)
    }

    @Test
    func toArray() {
        let sut = makeSut()

        #expect(sut.toArray() == [1, 2, 3, 4, 5, 6])
    }

    @Test
    func determinant() {
        let sut = makeSut()

        #expect(sut.determinant() == -2)
    }

    @Test
    func inverted() {
        let result = makeSut().inverted()

        #expect(result.m11 == -2)
        #expect(result.m12 == 1)
        #expect(result.m21 == 1.5)
        #expect(result.m22 == -0.5)
        #expect(result.m31 == 1)
        #expect(result.m32 == -2)
    }

    @Test
    func add() {
        let result = Matrix.add(makeSut(), makeSut())

        #expect(result.m11 == 2)
        #expect(result.m12 == 4)
        #expect(result.m21 == 6)
        #expect(result.m22 == 8)
        #expect(result.m31 == 10)
        #expect(result.m32 == 12)
    }

    @Test
    func subtract() {
        let result = Matrix.subtract(makeSut(), makeSut())

        #expect(result.m11 == 0)
        #expect(result.m12 == 0)
        #expect(result.m21 == 0)
        #expect(result.m22 == 0)
        #expect(result.m31 == 0)
        #expect(result.m32 == 0)
    }

    @Test
    func multiplyScalar() {
        let result = Matrix.multiply(makeSut(), 3)

        #expect(result.m11 == 3)
        #expect(result.m12 == 6)
        #expect(result.m21 == 9)
        #expect(result.m22 == 12)
        #expect(result.m31 == 15)
        #expect(result.m32 == 18)
    }

    @Test
    func multiplyMatrix() {
        let result = Matrix.multiply(makeSut(), makeSut())

        #expect(result.m11 == 7)
        #expect(result.m12 == 10)
        #expect(result.m21 == 15)
        #expect(result.m22 == 22)
        #expect(result.m31 == 28)
        #expect(result.m32 == 40)
    }

    @Test
    func divideScalar() {
        let result = Matrix.divide(makeSut(), 3)

        #expect(abs(result.m11 - 0.3333333333333333) <= 1e-15)
        #expect(abs(result.m12 - 0.6666666666666666) <= 1e-15)
        #expect(abs(result.m21 - 1.0) <= 1e-15)
        #expect(abs(result.m22 - 1.3333333333333333) <= 1e-15)
        #expect(abs(result.m31 - 1.6666666666666665) <= 1e-15)
        #expect(abs(result.m32 - 2.0) <= 1e-15)
    }

    @Test
    func divideMatrix() {
        let result = Matrix.divide(makeSut(), makeSut())

        #expect(result.m11 == 1)
        #expect(result.m12 == 1)
        #expect(result.m21 == 1)
        #expect(result.m22 == 1)
        #expect(result.m31 == 1)
        #expect(result.m32 == 1)
    }

    @Test
    func negate() {
        let result = Matrix.negate(makeSut())

        #expect(result.m11 == -1)
        #expect(result.m12 == -2)
        #expect(result.m21 == -3)
        #expect(result.m22 == -4)
        #expect(result.m31 == -5)
        #expect(result.m32 == -6)
    }

    @Test
    func lerp_0() {
        let start = makeSut()
        let end = makePrimesSut()

        let result = Matrix.lerp(start: start, end: end, amount: 0)

        #expect(result == start)
    }

    @Test
    func lerp_1() {
        let start = makeSut()
        let end = makePrimesSut()

        let result = Matrix.lerp(start: start, end: end, amount: 1)

        #expect(result == end)
    }

    @Test
    func lerp() {
        let start = makeSut()
        let end = makePrimesSut()

        let result = Matrix.lerp(start: start, end: end, amount: 0.5)

        #expect(abs(result.m11 - 1.5) <= 1e-15)
        #expect(abs(result.m12 - 2.5) <= 1e-15)
        #expect(abs(result.m21 - 4) <= 1e-15)
        #expect(abs(result.m22 - 5.5) <= 1e-15)
        #expect(abs(result.m31 - 8) <= 1e-15)
        #expect(abs(result.m32 - 9.5) <= 1e-15)
    }

    @Test
    func lerp_negative() {
        let start = makeSut()
        let end = makePrimesSut()

        let result = Matrix.lerp(start: start, end: end, amount: -1)

        #expect(result.m11 == 0)
        #expect(result.m12 == 1)
        #expect(result.m21 == 1)
        #expect(result.m22 == 1)
        #expect(result.m31 == -1)
        #expect(result.m32 == -1)
    }

    @Test
    func lerp_positivePast1() {
        let start = makeSut()
        let end = makePrimesSut()

        let result = Matrix.lerp(start: start, end: end, amount: 2)

        #expect(result.m11 == 3)
        #expect(result.m12 == 4)
        #expect(result.m21 == 7)
        #expect(result.m22 == 10)
        #expect(result.m31 == 17)
        #expect(result.m32 == 20)
    }

    @Test
    func scalingVector() {
        let sut = Matrix.scaling(scale: .init(x: 2, y: 3))

        #expect(sut.m11 == 2)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 3)
        #expect(sut.m31 == 0)
        #expect(sut.m32 == 0)
    }

    @Test
    func scalingXY() {
        let sut = Matrix.scaling(x: 2, y: 3)

        #expect(sut.m11 == 2)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 3)
        #expect(sut.m31 == 0)
        #expect(sut.m32 == 0)
    }

    @Test
    func scalingScalar() {
        let sut = Matrix.scaling(scale: 2)

        #expect(sut.m11 == 2)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 2)
        #expect(sut.m31 == 0)
        #expect(sut.m32 == 0)
    }

    @Test
    func scalingXYCenter() {
        let sut = Matrix.scaling(x: 2, y: 3, center: .init(x: 4, y: 5))

        #expect(sut.m11 == 2)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 3)
        #expect(sut.m31 == -4)
        #expect(sut.m32 == -10)
    }

    @Test
    func rotationAngle() {
        let sut = Matrix.rotation(angle: Angle<Double>.pi / 2.0)

        #expect(abs(sut.m11 - 0) <= 1e-15)
        #expect(abs(sut.m12 - 1) <= 1e-15)
        #expect(abs(sut.m21 - -1) <= 1e-15)
        #expect(abs(sut.m22 - 0) <= 1e-15)
        #expect(abs(sut.m31 - 0) <= 1e-15)
        #expect(abs(sut.m32 - 0) <= 1e-15)
    }

    @Test
    func rotationAngleCenter() {
        let sut = Matrix.rotation(angle: Angle<Double>.pi / 2.0, center: .init(x: 2, y: 3))

        #expect(abs(sut.m11 - 0) <= 1e-15)
        #expect(abs(sut.m12 - 1) <= 1e-15)
        #expect(abs(sut.m21 - -1) <= 1e-15)
        #expect(abs(sut.m22 - 0) <= 1e-15)
        #expect(abs(sut.m31 - 5) <= 1e-15)
        #expect(abs(sut.m32 - 1) <= 1e-15)
    }

    @Test
    func translationByVector() {
        let sut = Matrix.translation(.init(x: 2, y: 3))

        #expect(sut.m11 == 1)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 1)
        #expect(sut.m31 == 2)
        #expect(sut.m32 == 3)
    }

    @Test
    func translationByXY() {
        let sut = Matrix.translation(x: 2, y: 3)

        #expect(sut.m11 == 1)
        #expect(sut.m12 == 0)
        #expect(sut.m21 == 0)
        #expect(sut.m22 == 1)
        #expect(sut.m31 == 2)
        #expect(sut.m32 == 3)
    }

    @Test
    func transformation() {
        let sut = Matrix
            .transformation(
                xScale: 2,
                yScale: 3,
                angle: Angle<Double>.pi / Angle(radians: 2),
                xOffset: 4,
                yOffset: 5
            )

        #expect(abs(sut.m11 - 0) <= 1e-15)
        #expect(abs(sut.m12 - 2) <= 1e-15)
        #expect(abs(sut.m21 - -3) <= 1e-15)
        #expect(abs(sut.m22 - 0) <= 1e-15)
        #expect(abs(sut.m31 - 4) <= 1e-15)
        #expect(abs(sut.m32 - 5) <= 1e-15)
    }

    @Test
    func transformPoint() {
        let sut = makeTransformSut()

        let result = Matrix.transformPoint(matrix: sut, point: .init(x: 13, y: 17))

        #expect(abs(result.x - -47) <= 1e-15)
        #expect(abs(result.y - 31) <= 1e-14)
    }

    @Test
    func skew() {
        let sut = Matrix.skew(angleX: Double.pi / 4, angleY: -Double.pi / 4)

        #expect(abs(sut.m11 - 1) <= 1e-15)
        #expect(abs(sut.m12 - 1) <= 1e-15)
        #expect(abs(sut.m21 - -1) <= 1e-15)
        #expect(abs(sut.m22 - 1) <= 1e-15)
        #expect(abs(sut.m31 - 0) <= 1e-15)
        #expect(abs(sut.m32 - 0) <= 1e-15)
    }

    @Test
    func invert() {
        let result = Matrix.invert(makeSut())

        #expect(result.m11 == -2)
        #expect(result.m12 == 1)
        #expect(result.m21 == 1.5)
        #expect(result.m22 == -0.5)
        #expect(result.m31 == 1)
        #expect(result.m32 == -2)
    }

    @Test
    func invert_zeroDeterminant() {
        let sut = Matrix3x2(m11: 0, m12: 0, m21: 0, m22: 0, m31: 0, m32: 0)

        #expect(sut.inverted() == .identity)
    }

    @Test
    func add_operator() {
        let result = makeSut() + makeSut()

        #expect(result.m11 == 2)
        #expect(result.m12 == 4)
        #expect(result.m21 == 6)
        #expect(result.m22 == 8)
        #expect(result.m31 == 10)
        #expect(result.m32 == 12)
    }

    @Test
    func assert_operator() {
        let result = +makeSut()

        #expect(result.m11 == 1)
        #expect(result.m12 == 2)
        #expect(result.m21 == 3)
        #expect(result.m22 == 4)
        #expect(result.m31 == 5)
        #expect(result.m32 == 6)
    }

    @Test
    func subtract_operator() {
        let result = makeSut() - makeSut()

        #expect(result.m11 == 0)
        #expect(result.m12 == 0)
        #expect(result.m21 == 0)
        #expect(result.m22 == 0)
        #expect(result.m31 == 0)
        #expect(result.m32 == 0)
    }

    @Test
    func negate_operator() {
        let result = -makeSut()

        #expect(result.m11 == -1)
        #expect(result.m12 == -2)
        #expect(result.m21 == -3)
        #expect(result.m22 == -4)
        #expect(result.m31 == -5)
        #expect(result.m32 == -6)
    }

    @Test
    func multiplyScalar_operator() {
        let result = makeSut() * 3

        #expect(result.m11 == 3)
        #expect(result.m12 == 6)
        #expect(result.m21 == 9)
        #expect(result.m22 == 12)
        #expect(result.m31 == 15)
        #expect(result.m32 == 18)
    }

    @Test
    func multiplyScalar_operator_reversed() {
        let result = 3 * makeSut()

        #expect(result.m11 == 3)
        #expect(result.m12 == 6)
        #expect(result.m21 == 9)
        #expect(result.m22 == 12)
        #expect(result.m31 == 15)
        #expect(result.m32 == 18)
    }

    @Test
    func multiplyMatrix_operator() {
        let result = makeSut() * makeSut()

        #expect(result.m11 == 7)
        #expect(result.m12 == 10)
        #expect(result.m21 == 15)
        #expect(result.m22 == 22)
        #expect(result.m31 == 28)
        #expect(result.m32 == 40)
    }

    @Test
    func divideScalar_operator() {
        let result = makeSut() / 3.0

        #expect(abs(result.m11 - 0.3333333333333333) <= 1e-15)
        #expect(abs(result.m12 - 0.6666666666666666) <= 1e-15)
        #expect(abs(result.m21 - 1.0) <= 1e-15)
        #expect(abs(result.m22 - 1.3333333333333333) <= 1e-15)
        #expect(abs(result.m31 - 1.6666666666666665) <= 1e-15)
        #expect(abs(result.m32 - 2.0) <= 1e-15)
    }

    @Test
    func divideMatrix_operator() {
        let result = makeSut() / makeSut()

        #expect(result.m11 == 1)
        #expect(result.m12 == 1)
        #expect(result.m21 == 1)
        #expect(result.m22 == 1)
        #expect(result.m31 == 1)
        #expect(result.m32 == 1)
    }

    @Test
    func transformRect() {
        let sut = makeTransformSut()
        let rect = Rectangle2D(x: 3, y: 4, width: 10, height: 12)

        let result = sut.transform(rect)

        #expect(abs(result.x - -44) <= 1e-15)
        #expect(abs(result.y - 11) <= 1e-15)
        #expect(abs(result.width - 36) <= 1e-15)
        #expect(abs(result.height - 20) <= 1e-14)
    }

    @Test
    func transformPoint_instance() {
        let sut = makeTransformSut()

        let result = sut.transform(Vector2D(x: 13, y: 17))

        #expect(abs(result.x - -47) <= 1e-15)
        #expect(abs(result.y - 31) <= 1e-14)
    }

    @Test
    func transformPoints() {
        let sut = makeTransformSut()

        let result = sut.transform(points: [
            Vector2D(x: 13, y: 17),
            Vector2D(x: 3, y: 5),
            Vector2D(x: 15, y: 8)
        ])

        assertEqual(result[0], .init(x: -47, y: 31), accuracy: 1e-14)
        assertEqual(result[1], .init(x: -11, y: 11), accuracy: 1e-14)
        assertEqual(result[2], .init(x: -20, y: 35), accuracy: 1e-14)
    }

    @Test
    func transformPoints_emptyArray() {
        let sut = makeSut()

        let result = sut.transform(points: [Vector2D]())

        #expect(result == [])
    }
}

extension Matrix3x2Tests {
    /// Creates a test `Matrix` with `Matrix(m11: 1, m12: 2, m21: 3, m22: 4, m31: 5, m32: 6)`.
    func makeSut() -> Matrix {
        Matrix(m11: 1, m12: 2, m21: 3, m22: 4, m31: 5, m32: 6)
    }

    /// Creates a test `Matrix` with `Matrix(m11: 2, m12: 3, m21: 5, m22: 7, m31: 11, m32: 13)`.
    func makePrimesSut() -> Matrix {
        Matrix(m11: 2, m12: 3, m21: 5, m22: 7, m31: 11, m32: 13)
    }

    /// Creates a test `Matrix` with `Matrix.transformation(xScale: 2, yScale: 3, angle: .pi / 2, xOffset: 4, yOffset: 5)`.
    func makeTransformSut() -> Matrix {
        Matrix
            .transformation(
                xScale: 2,
                yScale: 3,
                angle: Angle<Double>.pi / 2.0,
                xOffset: 4,
                yOffset: 5
            )
    }
}
