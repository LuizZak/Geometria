import Testing
import Geometria
import TestCommons

struct Rectangle2Tests {
    typealias Rectangle = Rectangle2D

    @Test
    func description() {
        #expect(Rectangle(x: 0, y: 1, width: 2, height: 3).description == "NRectangle<Vector2<Double>>(x: 0.0, y: 1.0, width: 2.0, height: 3.0)")
    }
}

// MARK: VectorAdditive Conformance

extension Rectangle2Tests {
    @Test
    func right() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.right == 4)
    }

    @Test
    func bottom() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.bottom == 6)
    }

    @Test
    func topRight() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.topRight == .init(x: 4, y: 2))
    }

    @Test
    func bottomLeft() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.bottomLeft == .init(x: 1, y: 6))
    }

    @Test
    func bottomRight() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.bottomRight == .init(x: 4, y: 6))
    }

    @Test
    func corners() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.corners == [
            .init(x: 1, y: 2),
            .init(x: 4, y: 2),
            .init(x: 4, y: 6),
            .init(x: 1, y: 6)
        ])
    }

    @Test
    func initWithLeftTopRightBottom() {
        let sut = Rectangle(left: 1, top: 2, right: 3, bottom: 5)

        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 2, y: 3))
    }

    @Test
    func movingRightTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.movingRight(to: 11)

        #expect(result.location == .init(x: 8, y: 2))
        #expect(result.size == .init(x: 3, y: 4))
    }

    @Test
    func movingBottomTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.movingBottom(to: 11)

        #expect(result.location == .init(x: 1, y: 7))
        #expect(result.size == .init(x: 3, y: 4))
    }

    @Test
    func stretchingLeftTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.stretchingLeft(to: 0)

        #expect(result.location == .init(x: 0, y: 2))
        #expect(result.size == .init(x: 4, y: 4))
    }

    @Test
    func stretchingTopTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.stretchingTop(to: 0)

        #expect(result.location == .init(x: 1, y: 0))
        #expect(result.size == .init(x: 3, y: 6))
    }

    @Test
    func stretchingRightTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.stretchingRight(to: 7)

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 6, y: 4))
    }

    @Test
    func stretchingBottomTo() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.stretchingBottom(to: 11)

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 3, y: 9))
    }

    @Test
    func inset() {
        let sut = Rectangle(x: 1, y: 2, width: 13, height: 17)

        let result = sut.inset(.init(left: 1, top: 2, right: 3, bottom: 5))

        #expect(result.location == .init(x: 2, y: 4))
        #expect(result.size == .init(x: 9, y: 10))
    }
}

// MARK: VectorReal

extension Rectangle2Tests {
    @Test
    func transformedBounds_scale() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 2,
            yScale: 3,
            angle: Angle.zero,
            xOffset: 0,
            yOffset: 0
        )

        let result = sut.transformedBounds(matrix)

        #expect(result.location == .init(x: 2, y: 6))
        #expect(result.size == .init(x: 6, y: 12))
    }

    @Test
    func transformedBounds_rotation() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 1,
            yScale: 1,
            angle: Angle(radians: .pi / 2),
            xOffset: 0,
            yOffset: 0
        )

        let result = sut.transformedBounds(matrix)

        assertEqual(result.location, .init(x: -6, y: 1), accuracy: 1.0e-15)
        assertEqual(result.size, .init(x: 4, y: 3), accuracy: 1.0e-15)
    }

    @Test
    func transformedBounds_translate() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 1,
            yScale: 1,
            angle: Angle.zero,
            xOffset: 5,
            yOffset: 7
        )

        let result = sut.transformedBounds(matrix)

        assertEqual(result.location, .init(x: 6, y: 9), accuracy: 1.0e-15)
        assertEqual(result.size, .init(x: 3, y: 4), accuracy: 1.0e-15)
    }

    @Test
    func transformedBounds_scaleRotation() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 2,
            yScale: 3,
            angle: Angle(radians: .pi / 2),
            xOffset: 0,
            yOffset: 0
        )

        let result = sut.transformedBounds(matrix)

        assertEqual(result.location, .init(x: -18, y: 2), accuracy: 1.0e-15)
        assertEqual(result.size, .init(x: 12, y: 6), accuracy: 1.0e-14)
    }

    @Test
    func transformedBounds_rotationTranslation() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 1,
            yScale: 1,
            angle: Angle(radians: .pi / 2),
            xOffset: 5,
            yOffset: 7
        )

        let result = sut.transformedBounds(matrix)

        assertEqual(result.location, .init(x: -1, y: 8), accuracy: 1.0e-15)
        assertEqual(result.size, .init(x: 4, y: 3), accuracy: 1.0e-15)
    }

    @Test
    func transformedBounds_scaleRotationTranslation() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let matrix = Matrix3x2D.transformation(
            xScale: 2,
            yScale: 3,
            angle: Angle(radians: .pi / 2),
            xOffset: 5,
            yOffset: 7
        )

        let result = sut.transformedBounds(matrix)

        assertEqual(result.location, .init(x: -13, y: 9), accuracy: 1.0e-15)
        assertEqual(result.size, .init(x: 12, y: 6), accuracy: 1.0e-14)
    }
}

// MARK: VectorAdditive & VectorComparable Conformance

extension Rectangle2Tests {
    @Test
    func containsXY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.contains(x: 2, y: 3))
        #expect(sut.contains(x: 1, y: 2))
        #expect(sut.contains(x: 4, y: 2))
        #expect(sut.contains(x: 4, y: 6))
        #expect(sut.contains(x: 1, y: 6))
        #expect(!sut.contains(x: 0.9, y: 2))
        #expect(!sut.contains(x: 4.1, y: 2))
        #expect(!sut.contains(x: 4, y: 6.1))
        #expect(!sut.contains(x: 1, y: 6.1))
    }
}

// MARK: Vector: VectorMultiplicative Conformance

extension Rectangle2Tests {
    @Test
    func scaledByXY() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.scaledBy(x: 5, y: 7)

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 15, y: 28))
    }
}

// MARK: Scalar: FloatingPoint Conformance

extension Rectangle2Tests {
    @Test
    func floatingPointInitWithBinaryInteger() {
        let sut = Rectangle2D(x: 1, y: 2, width: 3, height: 4)

        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 3, y: 4))
    }
}
