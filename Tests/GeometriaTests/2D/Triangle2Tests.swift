import Testing
import Geometria
import TestCommons

struct Triangle2Tests {
    typealias Vector = Vector2D
    typealias Triangle = Triangle2<Vector>
}

// MARK: Vector: Vector2Multiplicative Conformance

extension Triangle2Tests {
    @Test
    func unitTriangle() {
        let sut = Triangle.unitTriangle

        #expect(sut.a == .init(x: 0, y: 0))
        #expect(sut.b == .init(x: 1, y: 0))
        #expect(sut.c == .init(x: 0, y: 1))
    }

    @Test
    func signedDoubleArea_emptyTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))

        #expect(sut.signedDoubleArea == 0.0)
    }

    @Test
    func signedDoubleArea_allZerosTriangle() {
        let sut = Triangle(a: .zero, b: .zero, c: .zero)

        #expect(sut.signedDoubleArea == 0.0)
    }

    @Test
    func signedDoubleArea_simpleRightTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 1, y: 0))

        #expect(sut.signedDoubleArea == 1.0)
    }

    @Test
    func signedDoubleArea_largeTriangle() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 131, y: 230),
            c: .init(x: 97, y: 10)
        )

        #expect(sut.signedDoubleArea == 21_000.0)
    }

    @Test
    func signedDoubleArea_largeTriangle_counterClockwise() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 97, y: 10),
            c: .init(x: 131, y: 230)
        )

        #expect(sut.signedDoubleArea == -21_000.0)
    }
}

// MARK: Vector: Vector2Multiplicative & VectorDivisible Conformance

extension Triangle2Tests {
    @Test
    func signedArea_emptyTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 0.5, y: 0.5))

        #expect(sut.signedArea == 0.0)
    }

    @Test
    func signedArea_allZerosTriangle() {
        let sut = Triangle(a: .zero, b: .zero, c: .zero)

        #expect(sut.signedArea == 0.0)
    }

    @Test
    func signedArea_simpleRightTriangle() {
        let sut = Triangle(a: .zero, b: .one, c: .init(x: 1, y: 0))

        #expect(sut.signedArea == 0.5)
    }

    @Test
    func signedArea_largeTriangle() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 131, y: 230),
            c: .init(x: 97, y: 10)
        )

        #expect(sut.signedArea == 10500.0)
    }

    @Test
    func signedArea_largeTriangle_counterClockwise() {
        let sut = Triangle(
            a: .zero,
            b: .init(x: 97, y: 10),
            c: .init(x: 131, y: 230)
        )

        #expect(sut.signedArea == -10500.0)
    }
}

// MARK: Vector: Vector2Multiplicative & VectorDivisible, Scalar: Comparable Conformance

extension Triangle2Tests {

    @Test
    func winding_clockwiseCartesian() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 1, y: 0),
            c: .one
        )

        #expect(sut.winding == -1)
    }

    @Test
    func winding_counterClockwiseCartesian() {
        let sut =
        Triangle(
            a: .zero,
            b: .one,
            c: .init(x: 1, y: 0)
        )

        #expect(sut.winding == 1)
    }

    @Test
    func winding_colinear_returnsZero() {
        let sut =
        Triangle(
            a: .zero,
            b: .one,
            c: .init(x: 2, y: 2)
        )

        #expect(sut.winding == 0)
    }

    @Test
    func winding_colinear_cBeforeB_returnsZero() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 2, y: 2),
            c: .one
        )

        #expect(sut.winding == 0)
    }
}

// MARK: VolumetricType Conformance

extension Triangle2Tests {
    @Test
    func contains_emptyTriangle() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 1, y: 0),
            c: .init(x: 2, y: 0)
        )

        #expect(!sut.contains(x: 0, y: 0))
        #expect(!sut.contains(x: 0, y: 1))
        #expect(!sut.contains(x: -1, y: 0))
    }

    // Some test cases derived from: https://jsfiddle.net/PerroAZUL/zdaY8/1/

    @Test
    func contains_triangle1() {
        let sut =
        Triangle(
            a: .init(x: 91, y: 34),
            b: .init(x: 432, y: 12),
            c: .init(x: 227, y: 230)
        )

        #expect(sut.contains(x: 282, y: 103))
        #expect(sut.contains(x: 339, y: 46))
        #expect(sut.contains(x: 301, y: 100))
        #expect(sut.contains(x: 191, y: 104))
        #expect(!sut.contains(x: 213, y: 12))
        #expect(!sut.contains(x: 385, y: 91))
        #expect(!sut.contains(x: 114, y: 101))
        #expect(!sut.contains(x: 53, y: 25))
        #expect(!sut.contains(x: 450, y: 6))
        #expect(!sut.contains(x: 228, y: 270))
    }

    @Test
    func contains_triangle1_counterClockwise() {
        let sut =
        Triangle(
            a: .init(x: 91, y: 34),
            b: .init(x: 227, y: 230),
            c: .init(x: 432, y: 12)
        )

        #expect(sut.contains(x: 282, y: 103))
        #expect(sut.contains(x: 339, y: 46))
        #expect(sut.contains(x: 301, y: 100))
        #expect(sut.contains(x: 191, y: 104))
        #expect(!sut.contains(x: 213, y: 12))
        #expect(!sut.contains(x: 385, y: 91))
        #expect(!sut.contains(x: 114, y: 101))
        #expect(!sut.contains(x: 53, y: 25))
        #expect(!sut.contains(x: 450, y: 6))
        #expect(!sut.contains(x: 228, y: 270))
    }

    @Test
    func contains_trianglePoints_returnsTrue() {
        let sut =
        Triangle(
            a: .zero,
            b: .one,
            c: .init(x: 1, y: 0)
        )

        #expect(sut.contains(sut.a))
        #expect(sut.contains(sut.b))
        #expect(sut.contains(sut.c))
    }

    @Test
    func contains_nonEmptyTriangle() {
        let sut =
        Triangle(
            a: .zero,
            b: .one,
            c: .init(x: 1, y: 0)
        )

        #expect(sut.contains(x: 0.25, y: 0.1))
        #expect(sut.contains(x: 0.5, y: 0.1))
        #expect(sut.contains(x: 0.75, y: 0.5))
        #expect(sut.contains(x: 0, y: 0))
        #expect(sut.contains(x: 1, y: 1))
        #expect(sut.contains(x: 1, y: 0))
        #expect(!sut.contains(x: -1, y: 0))
        #expect(!sut.contains(x: 0, y: -1))
        #expect(!sut.contains(x: 0, y: 1))
    }

    @Test
    func contains_nonEmptyTriangle_counterClockwise() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 1, y: 0),
            c: .one
        )

        #expect(sut.contains(x: 0.25, y: 0.1))
        #expect(sut.contains(x: 0.5, y: 0.1))
        #expect(sut.contains(x: 0.75, y: 0.5))
        #expect(sut.contains(x: 0, y: 0))
        #expect(sut.contains(x: 1, y: 1))
        #expect(sut.contains(x: 1, y: 0))
        #expect(!sut.contains(x: -1, y: 0))
        #expect(!sut.contains(x: 0, y: -1))
        #expect(!sut.contains(x: 0, y: 1))
    }

    @Test
    func toBarycentricXY() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(x: sut.center.x, y: sut.center.y)

        #expect(result.wa == 0.33333333333333326)
        #expect(result.wb == 0.33333333333333337)
        #expect(result.wc == 0.33333333333333337)
    }

    @Test
    func toBarycentric_aPoint() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(sut.a)

        #expect(result.wa == 1.0)
        #expect(result.wb == 0.0)
        #expect(result.wc == 0.0)
    }

    @Test
    func toBarycentric_bPoint() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(sut.b)

        #expect(result.wa == 0.0)
        #expect(result.wb == 1.0)
        #expect(result.wc == 0.0)
    }

    @Test
    func toBarycentric_cPoint() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(sut.c)

        #expect(result.wa == 0.0)
        #expect(result.wb == 0.0)
        #expect(result.wc == 1.0)
    }

    @Test
    func toBarycentric_center() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(sut.center)

        #expect(result.wa == 0.33333333333333326)
        #expect(result.wb == 0.33333333333333337)
        #expect(result.wc == 0.33333333333333337)
    }

    @Test
    func toBarycentric_extrapolated() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 10),
            c: .init(x: 10, y: 0)
        )

        let result = sut.toBarycentric(.init(x: 20, y: 20))

        #expect(result.wa == -1.0)
        #expect(result.wb == 2.0)
        #expect(result.wc == 0.0)
    }

    @Test
    func toBarycentric_extrapolated_reversedTriangle() {
        let sut =
        Triangle(
            a: .zero,
            b: .init(x: 10, y: 0),
            c: .init(x: 10, y: 10)
        )

        let result = sut.toBarycentric(.init(x: 20, y: 20))

        #expect(result.wa == -1.0)
        #expect(result.wb == 0.0)
        #expect(result.wc == 2.0)
    }

    @Test
    func toBarycentric_emptyAreaTriangle_returnsZero() {
        let sut = Triangle(a: .zero, b: .one, c: .zero)

        let result = sut.toBarycentric(.init(x: 20, y: 20))

        #expect(result.wa == 0.0)
        #expect(result.wb == 0.0)
        #expect(result.wc == 0.0)
    }
}

// MARK: ConvexType Conformance

extension Triangle2Tests {
    typealias Line = Line2D
    typealias LineSegment = LineSegment2D

    @Test
    func intersectionWith_line_noIntersection() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = Line(x1: 0, y1: 9, x2: 10, y2: 9)

        assertEqual(
            sut.intersection(with: line),
            .noIntersection
        )
    }

    // TODO: Fix normal of point intersections to be an average of the two edge
    // TODO: normals.
    @Test
    func intersectionWith_line_singlePoint() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = Line(x1: 0, y1: 8, x2: 4, y2: 8)

        assertEqual(
            sut.intersection(with: line),
            .singlePoint(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 2.0, y: 8.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                )
            )
        )
    }

    @Test
    func intersectionWith_line_acrossEdge() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = Line(x1: 0, y1: 2, x2: 10, y2: 2)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.1,
                    point: .init(x: 1.0, y: 2.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                ),
                .init(
                    normalizedMagnitude: 0.7,
                    point: .init(x: 7.0, y: 2.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                )
            )
        )
    }

    @Test
    func intersectionWith_line_enterExit_across_pointingRight() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = Line(x1: 0, y1: 5, x2: 10, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.15,
                    point: .init(x: 1.5, y: 5.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                ),
                .init(
                    normalizedMagnitude: 0.45,
                    point: .init(x: 4.5, y: 5.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                )
            )
        )
    }

    @Test
    func intersectionWith_line_enterExit_across_pointingLeft() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = Line(x1: 10, y1: 5, x2: 0, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.55,
                    point: .init(x: 4.5, y: 5.0),
                    normal: .init(x: 0.9863939238321437, y: -0.1643989873053573)
                ),
                .init(
                    normalizedMagnitude: 0.85,
                    point: .init(x: 1.5000000000000002, y: 5.0),
                    normal: .init(x: 0.9863939238321437, y: -0.1643989873053573)
                )
            )
        )
    }

    @Test
    func intersectionWith_lineSegment_enter() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = LineSegment(x1: 0, y1: 5, x2: 2, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enter(
                .init(
                    normalizedMagnitude: 0.75,
                    point: .init(x: 1.5, y: 5.0),
                    normal: .init(x: -0.9863939238321437, y: 0.1643989873053573)
                )
            )
        )
    }

    @Test
    func intersectionWith_lineSegment_exit() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = LineSegment(x1: 2, y1: 5, x2: 10, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 0.3125,
                    point: .init(x: 4.5, y: 5.0),
                    normal: .init(x: -0.7682212795973759, y: -0.6401843996644799)
                )
            )
        )
    }

    @Test
    func intersectionWith_lineSegment_contained() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = LineSegment(x1: 2, y1: 3, x2: 3, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .contained
        )
    }

    @Test
    func intersectionWith_lineSegment_startsAfterIntersection() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = LineSegment(x1: 10, y1: 5, x2: 11, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .noIntersection
        )
    }

    @Test
    func intersectionWith_lineSegment_endsBeforeIntersection() {
        let sut = Triangle(
            a: .init(x: 1, y: 2),
            b: .init(x: 7, y: 2),
            c: .init(x: 2, y: 8)
        )
        let line = LineSegment(x1: -1, y1: 5, x2: 0, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .noIntersection
        )
    }
}
