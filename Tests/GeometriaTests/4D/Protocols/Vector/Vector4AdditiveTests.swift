import Testing
import Geometria
import TestCommons

struct Vector4AdditiveTests {
    private typealias Vector = TestVector

    @Test
    func initWithVector2() {
        let v2 = Vector2D(x: 1, y: 2)

        let result = Vector(v2)

        #expect(result.x == 1)
        #expect(result.y == 2)
        #expect(result.z == 0)
        #expect(result.w == 0)
    }

    @Test
    func initWithVector3() {
        let v2 = Vector3D(x: 1, y: 2, z: 3)

        let result = Vector(v2)

        #expect(result.x == 1)
        #expect(result.y == 2)
        #expect(result.z == 3)
        #expect(result.w == 0)
    }
}

// MARK: - Test Vector

extension Vector4AdditiveTests {
    fileprivate struct TestVector: Vector4Additive, Sendable {
        static let zero = Vector4AdditiveTests.TestVector()

        typealias Scalar = Double
        typealias SubVector3 = Vector3D
        typealias TakeDimensions = Vector4D.TakeDimensions

        var x: Scalar
        var y: Scalar
        var z: Scalar
        var w: Scalar

        init(x: Scalar, y: Scalar, z: Scalar, w: Scalar) {
            self.x = x
            self.y = y
            self.z = z
            self.w = w
        }

        init(repeating scalar: Double) {
            (x, y, z, w) = (scalar, scalar, scalar, scalar)
        }

        static func + (lhs: Self, rhs: Self) -> Self {
            return Self()
        }

        static func - (lhs: Self, rhs: Self) -> Self {
            return Self()
        }

        static func + (lhs: Self, rhs: Scalar) -> Self {
            return Self()
        }

        static func - (lhs: Self, rhs: Scalar) -> Self {
            return Self()
        }

        static func += (lhs: inout Self, rhs: Self) {
            lhs = Self()
        }

        static func -= (lhs: inout Self, rhs: Self) {
            lhs = Self()
        }

        static func += (lhs: inout Self, rhs: Scalar) {
            lhs = Self()
        }

        static func -= (lhs: inout Self, rhs: Scalar) {
            lhs = Self()
        }
    }
}
