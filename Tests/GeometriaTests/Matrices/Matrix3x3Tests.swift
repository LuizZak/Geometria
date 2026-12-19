import Testing
@testable import Geometria
import TestCommons

struct Matrix3x3Tests {
    let accuracy: Double = 1e-16

    typealias Matrix = Matrix3x3<Double>

    @Test
    func identity() {
        let sut = Matrix.identity

        assertEqual(sut.r0, (1, 0, 0))
        assertEqual(sut.r1, (0, 1, 0))
        assertEqual(sut.r2, (0, 0, 1))
    }

    @Test
    func equality() {
        #expect(Matrix(rows: (
                (0, 1, 3),
                (4, 5, 6),
                (7, 8, 9)
            )) == Matrix(rows: (
                (0, 1, 3),
                (4, 5, 6),
                (7, 8, 9)
            )))
    }

    @Test
    func unequality() {
        // cspell: disable-next-line
        // [D]ifferent value
        let D = 99.0

        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((D, 1, 2), (4, 5, 6), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, D, 2), (4, 5, 6), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, D), (4, 5, 6), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (D, 5, 6), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (4, D, 6), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (4, 5, D), (8, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (4, 5, 6), (D, 9, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, D, 10))))
        #expect(Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, 10))) != Matrix(rows: ((0, 1, 2), (4, 5, 6), (8, 9, D))))
    }

    @Test
    func rows() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        assertEqual(sut.r0, (0, 1, 2))
        assertEqual(sut.r1, (3, 4, 5))
        assertEqual(sut.r2, (6, 7, 8))
    }

    @Test
    func rows_set() {
        var sut = Matrix(repeating: 0)

        sut.r0 = (0, 1, 2)
        sut.r1 = (3, 4, 5)
        sut.r2 = (6, 7, 8)

        assertEqual(sut.r0, (0, 1, 2))
        assertEqual(sut.r1, (3, 4, 5))
        assertEqual(sut.r2, (6, 7, 8))
    }

    @Test
    func columns() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        assertEqual(sut.c0, (0, 3, 6))
        assertEqual(sut.c1, (1, 4, 7))
        assertEqual(sut.c2, (2, 5, 8))
    }

    @Test
    func columns_set() {
        var sut = Matrix(repeating: 0)

        sut.c0 = (0, 1, 2)
        sut.c1 = (3, 4, 5)
        sut.c2 = (6, 7, 8)

        assertEqual(sut.r0, (0, 3, 6))
        assertEqual(sut.r1, (1, 4, 7))
        assertEqual(sut.r2, (2, 5, 8))
    }

    @Test
    func rowsAsVectors() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        #expect(sut.r0Vec == Vector3D(x: 0, y: 1, z: 2))
        #expect(sut.r1Vec == Vector3D(x: 3, y: 4, z: 5))
        #expect(sut.r2Vec == Vector3D(x: 6, y: 7, z: 8))
    }

    @Test
    func columnsAsVector() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        #expect(sut.c0Vec == Vector3D(x: 0, y: 3, z: 6))
        #expect(sut.c1Vec == Vector3D(x: 1, y: 4, z: 7))
        #expect(sut.c2Vec == Vector3D(x: 2, y: 5, z: 8))
    }

    @Test
    func rowColumnCount() {
        let sut = Matrix()

        #expect(sut.rowCount == 3)
        #expect(sut.columnCount == 3)
    }

    @Test
    func testSubscript() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        // Row 0
        #expect(sut[0, 0] == 0)
        #expect(sut[1, 0] == 1)
        #expect(sut[2, 0] == 2)
        // Row 1
        #expect(sut[0, 1] == 3)
        #expect(sut[1, 1] == 4)
        #expect(sut[2, 1] == 5)
        // Row 2
        #expect(sut[0, 2] == 6)
        #expect(sut[1, 2] == 7)
        #expect(sut[2, 2] == 8)
    }

    @Test
    func subscript_set() {
        var sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        // Row 0
        sut[0, 0] = 0 * 2 + 1
        sut[1, 0] = 1 * 2 + 1
        sut[2, 0] = 2 * 2 + 1
        // Row 1
        sut[0, 1] = 4 * 2 + 1
        sut[1, 1] = 5 * 2 + 1
        sut[2, 1] = 6 * 2 + 1
        // Row 2
        sut[0, 2] = 8 * 2 + 1
        sut[1, 2] = 9 * 2 + 1
        sut[2, 2] = 10 * 2 + 1

        assertEqual(sut.r0, ( 1,  3,  5))
        assertEqual(sut.r1, ( 9, 11, 13))
        assertEqual(sut.r2, (17, 19, 21))
    }

    @Test
    func trace() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        #expect(sut.trace == 12)
    }

    @Test
    func description() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        #expect(sut.description == "Matrix3x3<Double>(rows: ((0.0, 1.0, 2.0), (3.0, 4.0, 5.0), (6.0, 7.0, 8.0)))")
    }

    @Test
    func testInit() {
        let sut = Matrix()

        assertEqual(sut.r0, (1, 0, 0))
        assertEqual(sut.r1, (0, 1, 0))
        assertEqual(sut.r2, (0, 0, 1))
    }

    @Test
    func initWithRows() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        assertEqual(sut.r0, (0, 1, 2))
        assertEqual(sut.r1, (3, 4, 5))
        assertEqual(sut.r2, (6, 7, 8))
    }

    @Test
    func initWithVectorRows() {
        let sut = Matrix(rows: (
            Vector3D(x: 0, y: 1, z: 2),
            Vector3D(x: 3, y: 4, z: 5),
            Vector3D(x: 6, y: 7, z: 8)
        ))

        assertEqual(sut.r0, (0, 1, 2))
        assertEqual(sut.r1, (3, 4, 5))
        assertEqual(sut.r2, (6, 7, 8))
    }

    @Test
    func initRepeating() {
        let sut = Matrix(repeating: 1)

        assertEqual(sut.r0, (1, 1, 1))
        assertEqual(sut.r1, (1, 1, 1))
        assertEqual(sut.r2, (1, 1, 1))
    }

    @Test
    func initWithDiagonal() {
        let sut = Matrix(diagonal: (1, 2, 3))

        assertEqual(sut.r0, (1, 0, 0))
        assertEqual(sut.r1, (0, 2, 0))
        assertEqual(sut.r2, (0, 0, 3))
    }

    @Test
    func initWithScalarDiagonal() {
        let sut = Matrix(diagonal: 2)

        assertEqual(sut.r0, (2, 0, 0))
        assertEqual(sut.r1, (0, 2, 0))
        assertEqual(sut.r2, (0, 0, 2))
    }

    @Test
    func determinant() {
        let sut = Matrix(rows: (
            ( 1,  2,  3),
            ( 5,  7, 11),
            (13, 17, 19)
        ))

        #expect(sut.determinant() == 24.0)
    }

    @Test
    func transformPoint_vector3() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let vec = Vector3D(x: 0, y: 1, z: 2)

        let result = sut.transformPoint(vec)

        #expect(result.x == 5.0)
        #expect(result.y == 14.0)
        #expect(result.z == 23.0)
    }

    @Test
    func transformPoint_vector2() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let vec = Vector2D(x: 0, y: 1)

        let result = sut.transformPoint(vec)

        #expect(result.x == 0.2)
        #expect(result.y == 0.6)
    }

    @Test
    func transformPoint_vector2_translate() {
        let sut = Matrix(rows: (
            (1, 0,  4),
            (0, 1, -5),
            (0, 0,  1)
        ))
        let vec = Vector2D(x: 1, y: 2)

        let result = sut.transformPoint(vec)

        #expect(result.x == 5)
        #expect(result.y == -3)
    }

    @Test
    func transformVector_vector2() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let vec = Vector2D(x: 0, y: 1)

        let result = sut.transformVector(vec)

        #expect(result.x == 3.0)
        #expect(result.y == 9.0)
    }

    @Test
    func transposed() {
        let sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        let result = sut.transposed()

        assertEqual(result.r0, (0, 3, 6))
        assertEqual(result.r1, (1, 4, 7))
        assertEqual(result.r2, (2, 5, 8))
    }

    @Test
    func transpose() {
        var sut = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        sut.transpose()

        assertEqual(sut.r0, (0, 3, 6))
        assertEqual(sut.r1, (1, 4, 7))
        assertEqual(sut.r2, (2, 5, 8))
    }

    @Test
    func inverted() throws {
        let sut = Matrix(rows: (
            ( 1, 2, 1),
            (-7, 2, 4),
            ( 5, 0, 3)
        ))

        let result = try #require(sut.inverted())

        assertEqual(result.r0, (0.07692307692307692, -0.07692307692307692,  0.07692307692307692), accuracy: accuracy)
        assertEqual(result.r1, (0.52564102564102562, -0.02564102564102564, -0.14102564102564102), accuracy: accuracy)
        assertEqual(result.r2, (-0.1282051282051282,  0.1282051282051282,   0.20512820512820512), accuracy: accuracy)
    }

    @Test
    func inverted_identity_returnsIdentity() throws {
        let sut = Matrix.identity

        let result = try #require(sut.inverted())

        assertEqual(result.r0, Matrix.identity.r0, accuracy: accuracy)
        assertEqual(result.r1, Matrix.identity.r1, accuracy: accuracy)
        assertEqual(result.r2, Matrix.identity.r2, accuracy: accuracy)
    }

    @Test
    func inverted_0DeterminantMatrix_returnsNil() {
        let sut = Matrix(rows: (
            (1, 2, 3),
            (4, 5, 6),
            (7, 8, 9)
        ))

        #expect(sut.inverted() == nil)
    }

    @Test
    func make2DScaleXY() {
        let sut = Matrix.make2DScale(x: 1, y: 2)

        assertEqual(sut.r0, (1, 0, 0))
        assertEqual(sut.r1, (0, 2, 0))
        assertEqual(sut.r2, (0, 0, 1))
    }

    @Test
    func make2DScaleVector() {
        let vec = Vector2D(x: 1, y: 2)
        let sut = Matrix.make2DScale(vec)

        assertEqual(sut.r0, (1, 0, 0))
        assertEqual(sut.r1, (0, 2, 0))
        assertEqual(sut.r2, (0, 0, 1))
    }

    @Test
    func make2DRotation() {
        let sut = Matrix.make2DRotation(.pi / 3)

        assertEqual(sut.r0, ( 0.5000000000000001, 0.8660254037844386, 0), accuracy: accuracy)
        assertEqual(sut.r1, (-0.8660254037844386, 0.5000000000000001, 0), accuracy: accuracy)
        assertEqual(sut.r2, (0, 0, 1), accuracy: accuracy)
    }

    @Test
    func make2DRotation_halfPi() {
        let sut = Matrix.make2DRotation(.pi / 2)

        assertEqual(sut.r0, ( 0, 1, 0), accuracy: accuracy)
        assertEqual(sut.r1, (-1, 0, 0), accuracy: accuracy)
        assertEqual(sut.r2, ( 0, 0, 1), accuracy: accuracy)
    }

    @Test
    func make2DRotation_minusHalfPi() {
        let sut = Matrix.make2DRotation(-.pi / 2)

        assertEqual(sut.r0, (0, -1, 0), accuracy: accuracy)
        assertEqual(sut.r1, (1,  0, 0), accuracy: accuracy)
        assertEqual(sut.r2, (0,  0, 1), accuracy: accuracy)
    }

    @Test
    func make2DTranslationXYZ() {
        let sut = Matrix.make2DTranslation(x: 1, y: 2)

        assertEqual(sut.r0, (1, 0, 1), accuracy: accuracy)
        assertEqual(sut.r1, (0, 1, 2), accuracy: accuracy)
        assertEqual(sut.r2, (0, 0, 1), accuracy: accuracy)
    }

    @Test
    func make2DTranslationVector() {
        let vec = Vector2D(x: 1, y: 2)

        let sut = Matrix.make2DTranslation(vec)

        assertEqual(sut.r0, (1, 0, 1), accuracy: accuracy)
        assertEqual(sut.r1, (0, 1, 2), accuracy: accuracy)
        assertEqual(sut.r2, (0, 0, 1), accuracy: accuracy)
    }

    @Test
    func make3DMakeSkewSymmetricCrossProduct_rightHanded() {
        let a = Vector3D(x: 1, y: 2, z: 3)

        let sut = Matrix.make3DSkewSymmetricCrossProduct(a, orientation: .rightHanded)

        assertEqual(sut.r0, ( 0, -3,  2), accuracy: accuracy)
        assertEqual(sut.r1, ( 3,  0, -1), accuracy: accuracy)
        assertEqual(sut.r2, (-2,  1,  0), accuracy: accuracy)
    }

    @Test
    func make3DMakeSkewSymmetricCrossProduct_leftHanded() {
        let a = Vector3D(x: 1, y: 2, z: 3)

        let sut = Matrix.make3DSkewSymmetricCrossProduct(a, orientation: .leftHanded)

        assertEqual(sut.r0, ( 0,  3, -2), accuracy: accuracy)
        assertEqual(sut.r1, (-3,  0,  1), accuracy: accuracy)
        assertEqual(sut.r2, ( 2, -1,  0), accuracy: accuracy)
    }

    @Test
    func make3DMakeSkewSymmetricCrossProduct_multiplyingProducesCrossProduct_rightHanded() {
        let a = Vector3D(x: 1, y: 0, z: 0)
        let b = Vector3D(x: 0, y: 1, z: 0)
        let cross = a.cross(b)
        let sut = Matrix.make3DSkewSymmetricCrossProduct(a, orientation: .rightHanded)

        let result = sut.transformPoint(b)

        #expect(result.x == cross.x)
        #expect(result.y == cross.y)
        #expect(result.z == cross.z)
    }

    @Test
    func make3DMakeSkewSymmetricCrossProduct_multiplyingProducesCrossProduct_leftHanded() {
        let a = Vector3D(x: 1, y: 0, z: 0)
        let b = Vector3D(x: 0, y: 1, z: 0)
        let cross = -a.cross(b)
        let sut = Matrix.make3DSkewSymmetricCrossProduct(a, orientation: .leftHanded)

        let result = sut.transformPoint(b)

        #expect(result.x == cross.x)
        #expect(result.y == cross.y)
        #expect(result.z == cross.z)
    }

    @Test
    func addition() {
        let lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        let result = lhs + rhs

        assertEqual(result.r0, ( 9, 11, 13))
        assertEqual(result.r1, (15, 17, 19))
        assertEqual(result.r2, (21, 23, 25))
    }

    @Test
    func addition_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        lhs += rhs

        assertEqual(lhs.r0, ( 9, 11, 13))
        assertEqual(lhs.r1, (15, 17, 19))
        assertEqual(lhs.r2, (21, 23, 25))
    }

    @Test
    func subtraction() {
        let lhs = Matrix(rows: (
            (3, 5, 4),
            (0, 2, 1),
            (6, 8, 7)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        let result = lhs - rhs

        assertEqual(result.r0, ( -6,  -5,  -7))
        assertEqual(result.r1, (-12, -11, -13))
        assertEqual(result.r2, ( -9,  -8, -10))
    }

    @Test
    func subtraction_inPlace() {
        var lhs = Matrix(rows: (
            (3, 5, 4),
            (0, 2, 1),
            (6, 8, 7)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        lhs -= rhs

        assertEqual(lhs.r0, ( -6,  -5,  -7))
        assertEqual(lhs.r1, (-12, -11, -13))
        assertEqual(lhs.r2, ( -9,  -8, -10))
    }

    @Test
    func negate() {
        let lhs = Matrix(rows: (
            (-0,  1,   2),
            (-4,  5,  -6),
            ( 8, -9,  10)
        ))

        let result = -lhs

        assertEqual(result.r0, (  0,  -1,  -2))
        assertEqual(result.r1, (  4,  -5,   6))
        assertEqual(result.r2, ( -8,   9, -10))
    }

    @Test
    func multiplication_withScalar() {
        let lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        let result = lhs * 2

        assertEqual(result.r0, ( 0,  2,  4))
        assertEqual(result.r1, ( 6,  8, 10))
        assertEqual(result.r2, (12, 14, 16))
    }

    @Test
    func multiplication_withScalar_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))

        lhs *= 2

        assertEqual(lhs.r0, ( 0,  2,  4))
        assertEqual(lhs.r1, ( 6,  8, 10))
        assertEqual(lhs.r2, (12, 14, 16))
    }

    @Test
    func division_withScalar() {
        let lhs = Matrix(rows: (
            ( 0,  2,  4),
            ( 6,  8, 10),
            (12, 14, 16)
        ))

        let result = lhs / 2

        assertEqual(result.r0, (0, 1, 2))
        assertEqual(result.r1, (3, 4, 5))
        assertEqual(result.r2, (6, 7, 8))
    }

    @Test
    func division_withScalar_inPlace() {
        var lhs = Matrix(rows: (
            ( 0,  2,  4),
            ( 6,  8, 10),
            (12, 14, 16)
        ))

        lhs /= 2

        assertEqual(lhs.r0, (0, 1, 2))
        assertEqual(lhs.r1, (3, 4, 5))
        assertEqual(lhs.r2, (6, 7, 8))
    }

    @Test
    func multiply() {
        let lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        let result = lhs * rhs

        assertEqual(result.r0, ( 42.0,  45.0,  48.0))
        assertEqual(result.r1, (150.0, 162.0, 174.0))
        assertEqual(result.r2, (258.0, 279.0, 300.0))
    }

    @Test
    func multiply_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1, 2),
            (3, 4, 5),
            (6, 7, 8)
        ))
        let rhs = Matrix(rows: (
            ( 9, 10, 11),
            (12, 13, 14),
            (15, 16, 17)
        ))

        lhs *= rhs

        assertEqual(lhs.r0, ( 42.0,  45.0,  48.0))
        assertEqual(lhs.r1, (150.0, 162.0, 174.0))
        assertEqual(lhs.r2, (258.0, 279.0, 300.0))
    }
}
