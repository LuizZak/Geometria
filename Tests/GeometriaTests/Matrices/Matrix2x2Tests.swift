import Testing
import Geometria
import TestCommons

struct Matrix2x2Tests {
    let accuracy: Double = 1e-16

    typealias Matrix = Matrix2x2<Double>

    @Test
    func identity() {
        let sut = Matrix.identity

        assertEqual(sut.r0, (1, 0))
        assertEqual(sut.r1, (0, 1))
    }

    @Test
    func equality() {
        #expect(Matrix(rows: (
                (0, 1),
                (2, 3)
            )) == Matrix(rows: (
                (0, 1),
                (2, 3)
            )))
    }

    @Test
    func unequality() {
        // cspell:disable-next-line
        // [D]ifferent value
        let D = 99.0

        #expect(Matrix(rows: ((0, 1), (2, 3))) != Matrix(rows: ((D, 1), (2, 3))))
        #expect(Matrix(rows: ((0, 1), (2, 3))) != Matrix(rows: ((0, D), (2, 3))))
        #expect(Matrix(rows: ((0, 1), (2, 3))) != Matrix(rows: ((0, 1), (D, 3))))
        #expect(Matrix(rows: ((0, 1), (2, 3))) != Matrix(rows: ((0, 1), (2, D))))
    }

    @Test
    func rows() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        assertEqual(sut.r0, (0, 1))
        assertEqual(sut.r1, (2, 3))
    }

    @Test
    func rows_set() {
        var sut = Matrix(repeating: 0)

        sut.r0 = (0, 1)
        sut.r1 = (2, 3)

        assertEqual(sut.r0, (0, 1))
        assertEqual(sut.r1, (2, 3))
    }

    @Test
    func columns() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        assertEqual(sut.c0, (0, 2))
        assertEqual(sut.c1, (1, 3))
    }

    @Test
    func columns_set() {
        var sut = Matrix(repeating: 0)

        sut.c0 = (0, 1)
        sut.c1 = (2, 3)

        assertEqual(sut.r0, (0, 2))
        assertEqual(sut.r1, (1, 3))
    }

    @Test
    func rowsAsVectors() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        #expect(sut.r0Vec == Vector2D(x: 0, y: 1))
        #expect(sut.r1Vec == Vector2D(x: 2, y: 3))
    }

    @Test
    func columnsAsVector() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        #expect(sut.c0Vec == Vector2D(x: 0, y: 2))
        #expect(sut.c1Vec == Vector2D(x: 1, y: 3))
    }

    @Test
    func rowColumnCount() {
        let sut = Matrix()

        #expect(sut.rowCount == 2)
        #expect(sut.columnCount == 2)
    }

    @Test
    func testSubscript() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        // Row 0
        #expect(sut[0, 0] == 0)
        #expect(sut[1, 0] == 1)
        // Row 1
        #expect(sut[0, 1] == 2)
        #expect(sut[1, 1] == 3)
    }

    @Test
    func subscript_set() {
        var sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        // Row 0
        sut[0, 0] = 0 * 2 + 1
        sut[1, 0] = 1 * 2 + 1
        // Row 1
        sut[0, 1] = 2 * 2 + 1
        sut[1, 1] = 3 * 2 + 1

        assertEqual(sut.r0, (1.0, 3.0))
        assertEqual(sut.r1, (5.0, 7.0))
    }

    @Test
    func trace() {
        let sut = Matrix(rows: (
            ( 1, 2),
            (-3, 4)
        ))

        #expect(sut.trace == 5)
    }

    @Test
    func description() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        #expect(sut.description == "Matrix2x2<Double>(rows: ((0.0, 1.0), (2.0, 3.0)))")
    }

    @Test
    func testInit() {
        let sut = Matrix()

        assertEqual(sut.r0, (1, 0))
        assertEqual(sut.r1, (0, 1))
    }

    @Test
    func initWithRows() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        assertEqual(sut.r0, (0, 1))
        assertEqual(sut.r1, (2, 3))
    }

    @Test
    func initWithVectorRows() {
        let sut = Matrix(rows: (
            Vector2D(x: 0, y: 1),
            Vector2D(x: 2, y: 3)
        ))

        assertEqual(sut.r0, (0, 1))
        assertEqual(sut.r1, (2, 3))
    }

    @Test
    func initRepeating() {
        let sut = Matrix(repeating: 1)

        assertEqual(sut.r0, (1, 1))
        assertEqual(sut.r1, (1, 1))
    }

    @Test
    func initWithDiagonal() {
        let sut = Matrix(diagonal: (1, 2))

        assertEqual(sut.r0, (1, 0))
        assertEqual(sut.r1, (0, 2))
    }

    @Test
    func initWithScalarDiagonal() {
        let sut = Matrix(diagonal: 2)

        assertEqual(sut.r0, (2, 0))
        assertEqual(sut.r1, (0, 2))
    }

    @Test
    func determinant() {
        let sut = Matrix(rows: (
            (1, 2),
            (3, 5)
        ))

        #expect(sut.determinant() == -1)
    }

    @Test
    func transformPointVector2() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))
        let vec = Vector2D(x: 0, y: 1)

        let result = sut.transformPoint(vec)

        #expect(result.x == 1.0)
        #expect(result.y == 3.0)
    }

    @Test
    func transposed() {
        let sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        let result = sut.transposed()

        assertEqual(result.r0, (0, 2))
        assertEqual(result.r1, (1, 3))
    }

    @Test
    func transpose() {
        var sut = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        sut.transpose()

        assertEqual(sut.r0, (0, 2))
        assertEqual(sut.r1, (1, 3))
    }

    @Test
    func inverted() throws {
        let sut = Matrix(rows: (
            ( 1, 2),
            (-7, 2)
        ))

        let result = try #require(sut.inverted())

        assertEqual(result.r0, ( 0.125, -0.125), accuracy: accuracy)
        assertEqual(result.r1, (0.4375, 0.0625), accuracy: accuracy)
    }

    @Test
    func inverted_identity_returnsIdentity() throws {
        let sut = Matrix.identity

        let result = try #require(sut.inverted())

        assertEqual(result.r0, Matrix.identity.r0, accuracy: accuracy)
        assertEqual(result.r1, Matrix.identity.r1, accuracy: accuracy)
    }

    @Test
    func inverted_0DeterminantMatrix_returnsNil() {
        let sut = Matrix(rows: (
            (1, 2),
            (2, 4)
        ))

        #expect(sut.inverted() == nil)
    }

    @Test
    func addition() {
        let lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        let result = lhs + rhs

        assertEqual(result.r0, (4,  6))
        assertEqual(result.r1, (8, 10))
    }

    @Test
    func addition_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        lhs += rhs

        assertEqual(lhs.r0, (4,  6))
        assertEqual(lhs.r1, (8, 10))
    }

    @Test
    func subtraction() {
        let lhs = Matrix(rows: (
            (1, 3),
            (2, 0)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        let result = lhs - rhs

        assertEqual(result.r0, (-3, -2))
        assertEqual(result.r1, (-4, -7))
    }

    @Test
    func subtraction_inPlace() {
        var lhs = Matrix(rows: (
            (1, 3),
            (2, 0)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        lhs -= rhs

        assertEqual(lhs.r0, (-3, -2))
        assertEqual(lhs.r1, (-4, -7))
    }

    @Test
    func negate() {
        let lhs = Matrix(rows: (
            (-0,  1),
            (-4,  5)
        ))

        let result = -lhs

        assertEqual(result.r0, (0,  -1))
        assertEqual(result.r1, (4,  -5))
    }

    @Test
    func multiplication_withScalar() {
        let lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        let result = lhs * 2

        assertEqual(result.r0, (0, 2))
        assertEqual(result.r1, (4, 6))
    }

    @Test
    func multiplication_withScalar_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))

        lhs *= 2

        assertEqual(lhs.r0, (0, 2))
        assertEqual(lhs.r1, (4, 6))
    }

    @Test
    func division_withScalar() {
        let lhs = Matrix(rows: (
            (0, 2),
            (4, 6)
        ))

        let result = lhs / 2

        assertEqual(result.r0, (0, 1))
        assertEqual(result.r1, (2, 3))
    }

    @Test
    func division_withScalar_inPlace() {
        var lhs = Matrix(rows: (
            (0, 2),
            (4, 6)
        ))

        lhs /= 2

        assertEqual(lhs.r0, (0, 1))
        assertEqual(lhs.r1, (2, 3))
    }

    @Test
    func multiply() {
        let lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        let result = lhs * rhs

        assertEqual(result.r0, ( 6.0,  7.0))
        assertEqual(result.r1, (26.0, 31.0))
    }

    @Test
    func multiply_inPlace() {
        var lhs = Matrix(rows: (
            (0, 1),
            (2, 3)
        ))
        let rhs = Matrix(rows: (
            (4, 5),
            (6, 7)
        ))

        lhs *= rhs

        assertEqual(lhs.r0, ( 6.0,  7.0))
        assertEqual(lhs.r1, (26.0, 31.0))
    }
}
