import Testing
import Geometria
import TestCommons

struct Ellipse2Tests {
    typealias Ellipse = Ellipse2D

    @Test
    func initWithRadiusXRadiusY() {
        let sut = Ellipse(center: .init(x: 1, y: 2), radiusX: 3, radiusY: 4)

        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.radius.x == 3)
        #expect(sut.radius.y == 4)
    }

    @Test
    func radiusX() {
        let sut = Ellipse(center: .init(x: 1, y: 2), radius: .init(x: 3, y: 4))

        #expect(sut.radiusX == 3)
    }

    @Test
    func radiusX_set() {
        var sut = Ellipse(center: .init(x: 1, y: 2), radius: .init(x: 3, y: 4))

        sut.radiusX = 5

        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.radius.x == 5)
        #expect(sut.radius.y == 4)
    }

    @Test
    func radiusY() {
        let sut = Ellipse(center: .init(x: 1, y: 2), radius: .init(x: 3, y: 4))

        #expect(sut.radiusY == 4)
    }

    @Test
    func radiusY_set() {
        var sut = Ellipse(center: .init(x: 1, y: 2), radius: .init(x: 3, y: 4))

        sut.radiusY = 5

        #expect(sut.center.x == 1)
        #expect(sut.center.y == 2)
        #expect(sut.radius.x == 3)
        #expect(sut.radius.y == 5)
    }
}

// MARK: Vector: VectorReal Conformance

extension Ellipse2Tests {
    @Test
    func containsXY() {
        let sut = Ellipse(center: .one, radius: .init(x: 1, y: 2))

        #expect(sut.contains(x: 1, y: 1))
        #expect(sut.contains(x: 0, y: 1))
        #expect(sut.contains(x: 2, y: 1))
        #expect(!sut.contains(x: 0, y: 0))
        #expect(!sut.contains(x: 2, y: 2))
    }
}

// MARK: Vector: Vector2FloatingPoint Conformance

extension Ellipse2Tests {
    @Test
    func foci_sphericalEllipse() {
        let sut = Ellipse(center: .one, radius: .init(x: 2, y: 2))

        let result = sut.foci()

        #expect(result.a == sut.center)
        #expect(result.b == sut.center)
    }

    @Test
    func foci_horizontalEllipse() {
        let sut = Ellipse(center: .one, radius: .init(x: 2, y: 1))

        let result = sut.foci()

        assertEqual(result.a, .init(x: -0.7320508075688772, y: 1), accuracy: 0.0001)
        assertEqual(result.b, .init(x: 2.732050807568877, y: 1), accuracy: 0.0001)
    }

    @Test
    func foci_verticalEllipse() {
        let sut = Ellipse(center: .one, radius: .init(x: 1, y: 2))

        let result = sut.foci()

        assertEqual(result.a, .init(x: 1, y: -0.7320508075688772), accuracy: 0.0001)
        assertEqual(result.b, .init(x: 1, y: 2.732050807568877), accuracy: 0.0001)
    }
}
