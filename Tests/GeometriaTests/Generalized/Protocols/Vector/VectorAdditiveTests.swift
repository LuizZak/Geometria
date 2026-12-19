import Testing
import Geometria
import TestCommons

struct VectorAdditiveTests {
    typealias Vector = Vector2D

    @Test
    func emptyInit() {
        let sut = TestVector()

        #expect(sut.v == .zero)
    }

    @Test
    func nonZeroScalarCount() {
        let vec0 = TestVector(repeating: 0)
        let vec1 = TestVector(repeating: 1)

        #expect(vec0.nonZeroScalarCount == 0)
        #expect(vec1.nonZeroScalarCount == 1)
    }

    @Test
    func addition_inPlace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector(x: 3, y: 4)

        vec1 += vec2

        #expect(vec1 == Vector(x: 4, y: 6))
    }

    @Test
    func addition_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2)

        vec1 += 1

        #expect(vec1 == Vector(x: 2, y: 3))
    }

    @Test
    func subtraction_inPlace() {
        var vec1 = Vector(x: 1, y: 2)
        let vec2 = Vector(x: 3, y: 5)

        vec1 -= vec2

        #expect(vec1 == Vector(x: -2, y: -3))
    }

    @Test
    func subtraction_withScalar_inPlace() {
        var vec1 = Vector(x: 1, y: 2)

        vec1 -= 1

        #expect(vec1 == Vector(x: 0, y: 1))
    }
}

// MARK: - Test Vector

extension VectorAdditiveTests {
    fileprivate struct TestVector: VectorAdditive, Sendable {
        typealias Scalar = Double

        static let zero = TestVector()

        var scalarCount: Int = 1

        subscript(index: Int) -> Scalar {
            get {
                v
            }
            set {
                v = newValue
            }
        }

        var v: Scalar

        init(repeating scalar: Double) {
            v = scalar
        }

        static func + (lhs: Self, rhs: Self) -> Self {
            Self()
        }

        static func - (lhs: Self, rhs: Self) -> Self {
            Self()
        }

        static func + (lhs: Self, rhs: Scalar) -> Self {
            Self()
        }

        static func - (lhs: Self, rhs: Scalar) -> Self {
            Self()
        }
    }
}
