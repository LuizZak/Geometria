import Testing
import Geometria
import TestCommons

struct Vector2MultiplicativeTests {
    typealias Vector = Vector2D

    @Test
    func unitX() {
        #expect(Vector.unitX == .init(x: 1, y: 0))
    }

    @Test
    func unitY() {
        #expect(Vector.unitY == .init(x: 0, y: 1))
    }

    @Test
    func cross() {
        let v1 = Vector(x: 10, y: 20)
        let v2 = Vector(x: 30, y: 40)

        #expect(v1.cross(v2) == -200)
    }

    @Test
    func tripleProduct() {
        let a = Vector(x: 20, y: 3)
        let b = Vector(x: -5, y: 15)
        let c = Vector.zero

        let ab = b - a
        let ac = c - a

        let result = ab.tripleProduct(ac, ab)

        assertEqual(
            result,
            .init(x: -3780.0, y: -7875.0),
            accuracy: 1e-15
        )
        assertEqual(
            result.normalized(),
            ab.leftRotated().normalized(),
            accuracy: 1e-15
        )
    }

    @Test
    func tripleProduct_flippedOnOrigin() {
        let a = Vector(x: 5, y: -15)
        let b = Vector(x: -20, y: -3)
        let c = Vector.zero

        let ab = b - a
        let ac = c - a

        let result = ab.tripleProduct(ac, ab)

        assertEqual(
            result,
            .init(x: 3780.0, y: 7875.0),
            accuracy: 1e-15
        )
        assertEqual(
            result.normalized(),
            ab.rightRotated().normalized(),
            accuracy: 1e-15
        )
    }

    @Test
    func areClockwise_clockwise() {
        let v0 = Vector(x: 3, y: 0)
        let v1 = Vector(x: 3, y: 3)
        let v2 = Vector(x: 0, y: 0)

        #expect(Vector.areClockwise(v0, v1, v2))
    }

    @Test
    func areClockwise_counterClockwise() {
        let v0 = Vector(x: 0, y: 0)
        let v1 = Vector(x: 3, y: 3)
        let v2 = Vector(x: 3, y: 0)

        #expect(!Vector.areClockwise(v0, v1, v2))
    }

    @Test
    func areClockwise_colinear() {
        let v0 = Vector(x: 0, y: 0)
        let v1 = Vector(x: 2, y: 2)
        let v2 = Vector(x: 3, y: 3)

        #expect(!Vector.areClockwise(v0, v1, v2))
    }

    @Test
    func winding_clockwise() {
        let v0 = Vector(x: 3, y: 0)
        let v1 = Vector(x: 3, y: 3)
        let v2 = Vector(x: 0, y: 0)

        #expect(Vector.winding(v0, v1, v2) == 9)
    }

    @Test
    func winding_counterClockwise() {
        let v0 = Vector(x: 0, y: 0)
        let v1 = Vector(x: 3, y: 3)
        let v2 = Vector(x: 3, y: 0)

        #expect(Vector.winding(v0, v1, v2) == -9)
    }

    @Test
    func winding_colinear() {
        let v0 = Vector(x: 0, y: 0)
        let v1 = Vector(x: 2, y: 2)
        let v2 = Vector(x: 3, y: 3)

        #expect(Vector.winding(v0, v1, v2) == 0.0)
    }
}
