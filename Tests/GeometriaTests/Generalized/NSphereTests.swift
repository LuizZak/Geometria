import Foundation
import Testing
import Geometria
import TestCommons

struct NSphereTests {
    typealias NSphere = Circle2D
    typealias Circle = Circle2<Vector2D>

    @Test
    func description() {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)

        #expect(sut.description == "NSphere<Vector2<Double>>(center: Vector2<Double>(x: 0.0, y: 1.0), radius: 2.0)")
    }

    @Test
    func codable() throws {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(NSphere.self, from: data)

        #expect(sut == result)
    }

    @Test
    func initWithCenterRadius() {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)

        #expect(sut.center == .init(x: 0, y: 1))
        #expect(sut.radius == 2)
    }

    @Test
    func initWithXYRadius() {
        let sut = NSphere(x: 0, y: 1, radius: 2)

        #expect(sut.center == .init(x: 0, y: 1))
        #expect(sut.radius == 2)
    }

    @Test
    func asEllipsoid() {
        let sut = NSphere(x: 1, y: 2, radius: 3)

        let result = sut.asEllipsoid

        #expect(result.center == sut.center)
        #expect(result.radius == .init(repeating: sut.radius))
    }
}

// MARK: BoundableType Conformance

extension NSphereTests {
    @Test
    func bounds() {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)

        let result = sut.bounds

        #expect(result.minimum == .init(x: -2, y: -1))
        #expect(result.maximum == .init(x: 2, y: 3))
    }
}

// MARK: Scalar: AdditiveArithmetic Conformance

extension NSphereTests {
    @Test
    func expandedBy() {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)

        let result = sut.expanded(by: 3)

        #expect(result.center == .init(x: 0, y: 1))
        #expect(result.radius == 5)
    }
}

// MARK: Vector: VectorMultiplicative

extension NSphereTests {
    @Test
    func unit() {
        let sut = NSphere.unit

        #expect(sut.center == .zero)
        #expect(sut.radius == 1)
    }
}

// MARK: Vector: VectorMultiplicative, Scalar: Comparable Conformance

extension NSphereTests {
    @Test
    func containsVector() {
        let sut = NSphere(center: .init(x: 0, y: 1), radius: 2)

        #expect(sut.contains(.init(x: 1, y: 1)))
        #expect(sut.contains(.init(x: 0, y: 1)))
        #expect(sut.contains(.init(x: -1, y: 1)))
        #expect(sut.contains(.init(x: -2, y: 1)))
        #expect(sut.contains(.init(x: 2, y: 1)))
        #expect(sut.contains(.init(x: 0, y: -1)))
        #expect(sut.contains(.init(x: 0, y: 0)))
        #expect(sut.contains(.init(x: 0, y: 3)))
        //
        #expect(!sut.contains(.init(x: -3, y: 1)))
        #expect(!sut.contains(.init(x: 3, y: 1)))
        #expect(!sut.contains(.init(x: 0, y: 4)))
        #expect(!sut.contains(.init(x: 0, y: -3)))
    }
}

// MARK: SignedDistanceMeasurableType Conformance

extension NSphereTests {
    @Test
    func signedDistanceTo_center() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 3)

        #expect(sut.signedDistance(to: sut.center) == -3)
    }

    @Test
    func signedDistanceTo_withinBounds() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 3)

        #expect(sut.signedDistance(to: .init(x: 3.5, y: 2)) == -0.5)
    }

    @Test
    func signedDistanceTo_onRadius() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 3)

        #expect(sut.signedDistance(to: .init(x: 4, y: 2)) == 0.0)
    }

    @Test
    func signedDistanceTo_outOfBounds() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 3)

        #expect(sut.signedDistance(to: .init(x: 6, y: 2)) == 2)
    }
}

// MARK: ConvexType & PointProjectableType Conformance

extension NSphereTests {
    @Test
    func projectUnclampedVector_atCenter() {
        let sut = Circle(center: .init(x: 1, y: 2), radius: 1)
        let point = Vector2D(x: 1, y: 2)

        let result = sut.project(point)

        #expect(result == .init(x: 1.7071067811865475, y: 2.7071067811865475))
    }

    @Test
    func projectUnclampedVector_fromTop() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 1)
        let point = Vector2D(x: 1, y: -2)

        let result = sut.project(point)

        #expect(result == .init(x: 1.0, y: 1.0))
    }

    @Test
    func projectUnclampedVector_fromRight() {
        let sut = NSphere(center: .init(x: 1, y: 2), radius: 1)
        let point = Vector2D(x: 3, y: 2)

        let result = sut.project(point)

        #expect(result == .init(x: 2.0, y: 2.0))
    }

    @Test
    func projectUnclampedVector_withinSphere() {
        let sut = NSphere(center: .init(x: 3, y: 5), radius: 2)
        let point = Vector2D(x: 2, y: 4)

        let result = sut.project(point)

        #expect(result == .init(x: 1.585786437626905, y: 3.585786437626905))
    }

    @Test
    func projectUnclampedVector_outsideSphere() {
        let sut = NSphere(center: .init(x: 3, y: 5), radius: 2)
        let point = Vector2D(x: 0, y: 0)

        let result = sut.project(point)

        #expect(result == .init(x: 1.971008489144947, y: 3.285014148574912))
    }
}

// 2D intersection tests
extension NSphereTests {
    typealias PointNormal = Geometria.PointNormal<Vector2D>
    typealias Line2 = Geometria.Line2<Vector2D>
    typealias Ray2 = Geometria.Ray2<Vector2D>
    typealias DRay2 = Geometria.DirectionalRay2<Vector2D>
    typealias LineSegment2 = Geometria.LineSegment2<Vector2D>

    @Test
    func intersectsLine_2d_originCircle() {
        let sut = Circle(center: .zero, radius: 1)

        // Horizontal line with Y = -2
        #expect(!sut.intersects(line: Line2(x1: -1, y1: -2, x2: 1, y2: -2))
        )
        // Horizontal line with Y = -1
        #expect(
            sut.intersects(line: Line2(x1: -1, y1: -1, x2: 1, y2: -1))
        )
        // Horizontal line with Y = 0
        #expect(
            sut.intersects(line: Line2(x1: -1, y1: 0, x2: 1, y2: 0))
        )
        // Horizontal line with Y = 1
        #expect(
            sut.intersects(line: Line2(x1: -1, y1: 1, x2: 1, y2: 1))
        )
        // Horizontal line with Y = 2
        #expect(!sut.intersects(line: Line2(x1: -1, y1: 2, x2: 1, y2: 2))
        )
        // Vertical line with X = -2
        #expect(!sut.intersects(line: Line2(x1: -2, y1: -1, x2: -2, y2: 1))
        )
        // Vertical line with X = -1
        #expect(
            sut.intersects(line: Line2(x1: -1, y1: -1, x2: -1, y2: 1))
        )
        // Vertical line with X = 0
        #expect(
            sut.intersects(line: Line2(x1: 0, y1: -1, x2: 0, y2: 1))
        )
        // Vertical line with X = 1
        #expect(
            sut.intersects(line: Line2(x1: 1, y1: -1, x2: 1, y2: 1))
        )
        // Vertical line with X = 2
        #expect(!sut.intersects(line: Line2(x1: 2, y1: -1, x2: 2, y2: 1))
        )
        // Tangential line
        #expect(
            sut.intersects(line: Line2(x1: 0, y1: 1, x2: 1, y2: 0))
        )
        // Tangential line, off radii
        #expect(!sut.intersects(line: Line2(x1: 0, y1: 2, x2: 2, y2: 0))
        )
    }

    @Test
    func intersectsLine_2d_offsetCircle() {
        let sut = Circle(center: .init(x: 2, y: 3), radius: 1)

        // Horizontal line with Y = 1
        #expect(!sut.intersects(line: Line2(x1: 0, y1: 1, x2: 4, y2: 1)))
        // Horizontal line with Y = 2
        #expect(
            sut.intersects(line: Line2(x1: 0, y1: 2, x2: 4, y2: 2))
        )
        // Horizontal line with Y = 3
        #expect(
            sut.intersects(line: Line2(x1: 0, y1: 3, x2: 4, y2: 3))
        )
        // Horizontal line with Y = 4
        #expect(
            sut.intersects(line: Line2(x1: 0, y1: 4, x2: 4, y2: 4))
        )
        // Horizontal line with Y = 5
        #expect(!sut.intersects(line: Line2(x1: 0, y1: 5, x2: 4, y2: 5)))
        // Vertical line with X = 0
        #expect(!sut.intersects(line: Line2(x1: 0, y1: 0, x2: 0, y2: 4)))
        // Vertical line with X = 1
        #expect(
            sut.intersects(line: Line2(x1: 1, y1: 0, x2: 1, y2: 4))
        )
        // Vertical line with X = 2
        #expect(
            sut.intersects(line: Line2(x1: 2, y1: 0, x2: 2, y2: 4))
        )
        // Vertical line with X = 3
        #expect(
            sut.intersects(line: Line2(x1: 3, y1: 0, x2: 3, y2: 4))
        )
        // Vertical line with X = 4
        #expect(!sut.intersects(line: Line2(x1: 4, y1: 0, x2: 4, y2: 4)))
        // Tangential line
        #expect(
            sut.intersects(line: Line2(x1: 2, y1: 4, x2: 3, y2: 2))
        )
        // Tangential line, off radii
        #expect(
            sut.intersects(line: Line2(x1: 2, y1: 5, x2: 4, y2: 1))
        )
    }

    // MARK: Line Intersection

    @Test
    func intersectionWithLine_line_noIntersection() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Line2(x1: -2, y1: 2, x2: 2, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_line_tangent() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Line2(x1: -2, y1: 1, x2: 2, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0, y: 1),
                    normal: .init(x: 0, y: 1)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_tangent_startsAfterCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Line2(x1: 1.1, y1: 1, x2: 5, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: -0.28205128205128205,
                    point: .init(x: 1.2497125841293429e-16, y: 1),
                    normal: .init(x: 1.2497125841293429e-16, y: 1)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_tangent_endsBeforeCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Line2(x1: -4.5, y1: 1, x2: -1, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 1.2857142857142858,
                    point: .init(x: 3.3306690738754696e-16, y: 1.0),
                    normal: .init(x: 3.3306690738754696e-16, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: -3, y1: 4.5, x2: 5, y2: 4.5)

        #expect(sut.intersection(with: line) == .enterExit(
                .init(
                    normalizedMagnitude: 0.3346405430584631,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 0.6653594569415369,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            ))
    }

    @Test
    func intersectionWithLine_line_across_startsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: 1, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -0.6614378277661477,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 0.6614378277661477,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across_endsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: -3, y1: 4.5, x2: 1, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.6692810861169262,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 1.3307189138830737,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across_startsAndEndsBeforeCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: -4, y1: 4.5, x2: -3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 3.6771243444677046,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 6.322875655532295,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across_startsAndEndsAfterCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: 4, y1: 4.5, x2: 5, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -4.322875655532295,
                    point: .init(x: -0.3228756555322949, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: 0.7500000000000001)
                ),
                .init(
                    normalizedMagnitude: -1.6771243444677046,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across_startsAndEndsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Line2(x1: 0.5, y1: 4.5, x2: 1.5, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -0.8228756555322954,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 1.8228756555322954,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_line_across_centerLine() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 1)
        let line = Line2(x1: -2, y1: 3, x2: 2, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 1.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: -0.0)
                )
            )
        )
    }

    // MARK: Ray Intersection

    @Test
    func intersectionWithLine_ray_noIntersection() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Ray2(x1: -2, y1: 2, x2: 2, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_ray_tangent() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Ray2(x1: -2, y1: 1, x2: 2, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0.0, y: 1.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_tangent_startsAfterCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Ray2(x1: 1.1, y1: 1, x2: 2, y2: 1)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_ray_tangent_endsBeforeCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = Ray2(x1: -1.5, y1: 1, x2: -1, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 3.0,
                    point: .init(x: 0.0, y: 1.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: -3, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.44618739074461744,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 0.8871459425887158,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across_startsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: 1, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 0.6614378277661477,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across_endsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: -3, y1: 4.5, x2: 1, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.6692810861169262,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 1.3307189138830737,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across_startsAndEndsBeforeCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: -4, y1: 4.5, x2: -3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 3.6771243444677046,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 6.322875655532295,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across_startsAndEndsAfterCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: 4, y1: 4.5, x2: 5, y2: 4.5)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_ray_across_startsAndEndsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = Ray2(x1: 0.5, y1: 4.5, x2: 1.5, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 1.8228756555322954,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_ray_across_centerLine() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 1)
        let line = Ray2(x1: -2, y1: 3, x2: 2, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 1.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: -0.0)
                )
            )
        )
    }

    // MARK: Directional Ray Intersection

    @Test
    func intersectionWithLine_dray_noIntersection() {
        let sut = Circle(center: .zero, radius: 1)
        let line = DRay2(x1: -2, y1: 2, x2: 2, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_dray_tangent() {
        let sut = Circle(center: .zero, radius: 1)
        let line = DRay2(x1: -2, y1: 1, x2: 2, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 0.0, y: 1.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_tangent_startsAfterCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = DRay2(x1: 1.1, y1: 1, x2: 2, y2: 1)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_dray_tangent_endsBeforeCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = DRay2(x1: -1.5, y1: 1, x2: -1, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 1.5,
                    point: .init(x: 0.0, y: 1.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: -3, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.6771243444677046,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 5.322875655532295,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across_startsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: 1, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 1.3228756555322954,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across_endsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: -3, y1: 4.5, x2: 1, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.6771243444677046,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 5.322875655532295,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across_startsAndEndsBeforeCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: -4, y1: 4.5, x2: -3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 3.6771243444677046,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 6.322875655532295,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across_startsAndEndsAfterCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: 4, y1: 4.5, x2: 5, y2: 4.5)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_dray_across_startsAndEndsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = DRay2(x1: 0.5, y1: 4.5, x2: 1.5, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 1.8228756555322954,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_dray_across_centerLine() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 1)
        let line = DRay2(x1: -2, y1: 3, x2: 2, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 0.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 4.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: -0.0)
                )
            )
        )
    }

    // MARK: Line Segment Intersection

    @Test
    func intersectionWithLine_lineSegment_noIntersection() {
        let sut = Circle(center: .zero, radius: 1)
        let line = LineSegment2(x1: -2, y1: 2, x2: 2, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_lineSegment_tangent() {
        let sut = Circle(center: .zero, radius: 1)
        let line = LineSegment2(x1: -2, y1: 1, x2: 2, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0.0, y: 1.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_lineSegment_tangent_startsAfterCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = LineSegment2(x1: 1, y1: 1, x2: 1.5, y2: 1)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_lineSegment_tangent_endsBeforeCircle() {
        let sut = Circle(center: .zero, radius: 1)
        let line = LineSegment2(x1: -1.5, y1: 1, x2: -1, y2: 1)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_lineSegment_across() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: -3, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.44618739074461744,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                ),
                .init(
                    normalizedMagnitude: 0.8871459425887158,
                    point: .init(x: 2.322875655532295, y: 4.5),
                    normal: .init(x: -0.6614378277661476, y: -0.7500000000000001)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_lineSegment_across_startsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: 1, y1: 4.5, x2: 3, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 0.6614378277661477,
                    point: .init(x: 2.3228756555322954, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: -0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_lineSegment_across_endsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: -3, y1: 4.5, x2: 1, y2: 4.5)

        assertEqual(
            sut.intersection(with: line),
            .enter(
                .init(
                    normalizedMagnitude: 0.6692810861169262,
                    point: .init(x: -0.32287565553229536, y: 4.5),
                    normal: .init(x: -0.6614378277661477, y: 0.75)
                )
            )
        )
    }

    @Test
    func intersectionWithLine_lineSegment_across_startsAndEndsBeforeCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: -4, y1: 4.5, x2: -3, y2: 4.5)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_lineSegment_across_startsAndEndsAfterCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: 4, y1: 4.5, x2: 5, y2: 4.5)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWithLine_lineSegment_across_startsAndEndsWithinCircle() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 2)
        let line = LineSegment2(x1: 0.5, y1: 4.5, x2: 1.5, y2: 4.5)

        assertEqual(sut.intersection(with: line), .contained)
    }

    @Test
    func intersectionWithLine_lineSegment_across_centerLine() {
        let sut = Circle(center: .init(x: 1, y: 3), radius: 1)
        let line = LineSegment2(x1: -2, y1: 3, x2: 2, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 0.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 1.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: -0.0)
                )
            )
        )
    }
}

// 3D intersection tests
extension NSphereTests {
    typealias Sphere = Geometria.NSphere<Vector3D>
    typealias Line3 = Geometria.Line3<Vector3D>

    @Test
    func intersectsLine_3d_originSphere() {
        let sut = Sphere(center: .zero,
                         radius: 1)

        // X plane line with Y = -2, Z = 0
        #expect(!sut.intersects(line: Line3(x1: -1, y1: -2, z1: 0, x2: 1, y2: -2, z2: 0)))
        // X plane line with Y = -1, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: -1, z1: 0, x2: 1, y2: -1, z2: 0))
        )
        // X plane line with Y = 0, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 0, z1: 0, x2: 1, y2: 0, z2: 0))
        )
        // X plane line with Y = 1, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 1, z1: 0, x2: 1, y2: 1, z2: 0))
        )
        // X plane line with Y = 2, Z = 0
        #expect(!sut.intersects(line: Line3(x1: -1, y1: 2, z1: 0, x2: 1, y2: 2, z2: 0)))
        // X plane line with Y = 0, Z = -1
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 0, z1: -1, x2: 1, y2: 0, z2: -1))
        )
        // X plane line with Y = 0, Z = 1
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 0, z1: 1, x2: 1, y2: 0, z2: 1))
        )

        // Y plane line with X = -2, Z = 0
        #expect(!sut.intersects(line: Line3(x1: -2, y1: -1, z1: 0, x2: -2, y2: 1, z2: 0)))
        // Y plane line with X = -1, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: -1, z1: 0, x2: -1, y2: 1, z2: 0))
        )
        // Y plane line with X = 0, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: 0, y1: -1, z1: 0, x2: 0, y2: 1, z2: 0))
        )
        // Y plane line with X = 1, Z = 0
        #expect(
            sut.intersects(line: Line3(x1: 1, y1: -1, z1: 0, x2: 1, y2: 1, z2: 0))
        )
        // Y plane line with X = 2, Z = 0
        #expect(!sut.intersects(line: Line3(x1: 2, y1: -1, z1: 0, x2: 2, y2: 1, z2: 0)))

        // Tangential line
        #expect(
            sut.intersects(line: Line3(x1: 1, y1: 1, z1: 1, x2: -1, y2: -1, z2: -1))
        )
        // Tangential line, off-radii
        #expect(!sut.intersects(line: Line3(x1: 0, y1: 2, z1: 2, x2: 2, y2: 0, z2: -2)))
    }

    @Test
    func intersectsLine_3d_offsetSphere() {
        let sut = Sphere(center: .init(x: 2, y: 3, z: 5),
                         radius: 1)

        // X plane line with Y = 2, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 2, z1: 5, x2: 1, y2: 2, z2: 5))
        )
        // X plane line with Y = 3, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 3, z1: 5, x2: 1, y2: 3, z2: 5))
        )
        // X plane line with Y = 4, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 4, z1: 5, x2: 1, y2: 4, z2: 5))
        )
        // X plane line with Y = 3, Z = 4
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 3, z1: 4, x2: 1, y2: 3, z2: 4))
        )
        // X plane line with Y = 3, Z = 6
        #expect(
            sut.intersects(line: Line3(x1: -1, y1: 3, z1: 6, x2: 1, y2: 3, z2: 6))
        )

        // Y plane line with X = 1, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: 1, y1: -1, z1: 5, x2: 1, y2: 1, z2: 5))
        )
        // Y plane line with X = 2, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: 2, y1: -1, z1: 5, x2: 2, y2: 1, z2: 5))
        )
        // Y plane line with X = 3, Z = 5
        #expect(
            sut.intersects(line: Line3(x1: 3, y1: -1, z1: 5, x2: 3, y2: 1, z2: 5))
        )

        // Tangential line
        #expect(
            sut.intersects(line: Line3(x1: 3, y1: 4, z1: 6, x2: 1, y2: 2, z2: 4))
        )
    }
}
