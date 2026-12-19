import Testing
import Geometria
import TestCommons

struct VectorComparableTests {
    @Test
    func min() {
        let vec1 = Vector2i(x: 2, y: -3)
        let vec2 = Vector2i(x: -1, y: 4)

        #expect(Geometria.min(vec1, vec2) == Vector2i(x: -1, y: -3))
    }

    @Test
    func max() {
        let vec1 = Vector2i(x: 2, y: -3)
        let vec2 = Vector2i(x: -1, y: 4)

        #expect(Geometria.max(vec1, vec2) == Vector2i(x: 2, y: 4))
    }

    @Test
    func minimalComponentIndex() {
        #expect(TestVectorComparable(x: -1, y: 2).minimalComponentIndex == 0)
        #expect(TestVectorComparable(x: 1, y: -2).minimalComponentIndex == 1)
    }

    @Test
    func minimalComponentIndex_equalXY() {
        #expect(TestVectorComparable(x: 1, y: 1).minimalComponentIndex == 1)
    }

    @Test
    func maximalComponentIndex() {
        #expect(TestVectorComparable(x: -1, y: 2).maximalComponentIndex == 1)
        #expect(TestVectorComparable(x: 1, y: -2).maximalComponentIndex == 0)
    }

    @Test
    func maximalComponentIndex_equalXY() {
        #expect(TestVectorComparable(x: 1, y: 1).maximalComponentIndex == 1)
    }

    @Test
    func greaterThan() {
        #expect(TestVectorComparable(x: 1, y: 1) > TestVectorComparable(x: 0, y: 0))
        #expect(!(TestVectorComparable(x: 0, y: 1) > TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 1, y: 0) > TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: 0) > TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: -1, y: 0) > TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: -1) > TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: -1, y: -1) > TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func greaterThan_mismatchedScalarCount_returnsFalse() {
        #expect(!(TestVectorComparable(x: 1, y: 1, scalarCount: 1) > TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func greaterThanOrEqualTo() {
        #expect(TestVectorComparable(x: 1, y: 1) >= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: 0, y: 1) >= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: 1, y: 0) >= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: 0, y: 0) >= TestVectorComparable(x: 0, y: 0))
        #expect(!(TestVectorComparable(x: -1, y: 0) >= TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: -1) >= TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: -1, y: -1) >= TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func greaterThanOrEqualTo_mismatchedScalarCount_returnsFalse() {
        #expect(!(TestVectorComparable(x: 1, y: 1, scalarCount: 1) >= TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func lessThan() {
        #expect(!(TestVectorComparable(x: 1, y: 1) < TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: 1) < TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 1, y: 0) < TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: 0) < TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: -1, y: 0) < TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: -1) < TestVectorComparable(x: 0, y: 0)))
        #expect(TestVectorComparable(x: -1, y: -1) < TestVectorComparable(x: 0, y: 0))
    }

    @Test
    func lessThan_mismatchedScalarCount_returnsFalse() {
        #expect(!(TestVectorComparable(x: -1, y: -1, scalarCount: 1) < TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func lessThanOrEqualTo() {
        #expect(!(TestVectorComparable(x: 1, y: 1) <= TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 0, y: 1) <= TestVectorComparable(x: 0, y: 0)))
        #expect(!(TestVectorComparable(x: 1, y: 0) <= TestVectorComparable(x: 0, y: 0)))
        #expect(TestVectorComparable(x: 0, y: 0) <= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: -1, y: 0) <= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: 0, y: -1) <= TestVectorComparable(x: 0, y: 0))
        #expect(TestVectorComparable(x: -1, y: -1) <= TestVectorComparable(x: 0, y: 0))
    }

    @Test
    func lessThanOrEqualTo_mismatchedScalarCount_returnsFalse() {
        #expect(!(TestVectorComparable(x: -1, y: -1, scalarCount: 1) <= TestVectorComparable(x: 0, y: 0)))
    }

    @Test
    func minimalComponent() {
        #expect(TestVectorComparable(x: -1, y: 2).minimalComponent == -1)
        #expect(TestVectorComparable(x: 1, y: -2).minimalComponent == -2)
    }

    @Test
    func maximalComponent() {
        #expect(TestVectorComparable(x: -1, y: 2).maximalComponent == 2)
        #expect(TestVectorComparable(x: 1, y: -2).maximalComponent == 1)
    }
}

private struct TestVectorComparable: VectorComparable {
    typealias Scalar = Double

    var x: Double
    var y: Double

    var scalarCount: Int

    subscript(index: Int) -> Double {
        get {
            switch index {
            case 0:
                return x
            case 1:
                return y
            default:
                fatalError("index out of bounds")
            }
        }
        set {
            switch index {
            case 0:
                x = newValue
            case 1:
                y = newValue
            default:
                fatalError("index out of bounds")
            }
        }
    }

    init(x: Double, y: Double, scalarCount: Int = 2) {
        self.x = x
        self.y = y
        self.scalarCount = scalarCount
    }

    init(repeating scalar: Double) {
        self.init(x: scalar, y: scalar)
    }

    static func pointwiseMin(
        _ lhs: TestVectorComparable,
        _ rhs: TestVectorComparable
    ) -> TestVectorComparable {

        TestVectorComparable(x: min(lhs.x, rhs.x), y: min(lhs.y, rhs.y))
    }

    static func pointwiseMax(
        _ lhs: TestVectorComparable,
        _ rhs: TestVectorComparable
    ) -> TestVectorComparable {

        TestVectorComparable(x: max(lhs.x, rhs.x), y: max(lhs.y, rhs.y))
    }
}
