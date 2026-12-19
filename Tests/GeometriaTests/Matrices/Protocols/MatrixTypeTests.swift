import Testing
import RealModule
import Geometria
import TestCommons

struct MatrixTypeTests {
    @Test
    func initWithRowMajorValues() {
        let values = [
            0.0, 1.0,  2.0,  3.0,
            4.0, 5.0,  6.0,  7.0,
            8.0, 9.0, 10.0, 11.0,
        ]
        let sut = TestMatrix4x4(rowMajorValues: values)

        #expect(sut.values == [
                0.0, 1.0,  2.0,  3.0,
                4.0, 5.0,  6.0,  7.0,
                8.0, 9.0, 10.0, 11.0,
            ])
    }

    @Test
    func initWithColumnMajorValues() {
        let values = [
            0.0, 4.0,  8.0,
            1.0, 5.0,  9.0,
            2.0, 6.0, 10.0,
            3.0, 7.0, 11.0,
        ]
        let sut = TestMatrix4x4(columnMajorValues: values)

        #expect(sut.values == [
                0.0, 1.0,  2.0,  3.0,
                4.0, 5.0,  6.0,  7.0,
                8.0, 9.0, 10.0, 11.0,
            ])
    }

    @Test
    func rowMajorValues() {
        let sut = TestMatrix4x4()

        let result = sut.rowMajorValues()

        #expect(result == [
                0.0, 1.0,  2.0,  3.0,
                4.0, 5.0,  6.0,  7.0,
                8.0, 9.0, 10.0, 11.0,
            ])
    }

    @Test
    func columnMajorValues() {
        let sut = TestMatrix4x4()

        let result = sut.columnMajorValues()

        #expect(result == [
                 0.0, 4.0,  8.0,
                 1.0, 5.0,  9.0,
                 2.0, 6.0, 10.0,
                 3.0, 7.0, 11.0,
            ])
    }
}

private struct TestMatrix4x4: MatrixType, Sendable {
    typealias Scalar = Double

    static let identity: Self = Self()

    var rowCount: Int = 3
    var columnCount: Int = 4

    var values: [Double]

    subscript(column: Int, row: Int) -> Scalar {
        get {
            return values[column + row * columnCount]
        }
        set {
            values[column + row * columnCount] = newValue
        }
    }

    init() {
        values = (0..<12).map(Double.init)
    }

    prefix static func - (operand: Self) -> Self {
        Self()
    }

    static func + (lhs: Self, rhs: Self) -> Self {
        Self()
    }

    static func - (lhs: Self, rhs: Self) -> Self {
        Self()
    }

    static func * (lhs: Self, rhs: Scalar) -> Self {
        Self()
    }

    static func / (lhs: Self, rhs: Scalar) -> Self {
        Self()
    }
}
