import Foundation
import Testing
import Geometria
import TestCommons

struct NRectangleTests {
    typealias Rectangle = Rectangle2D

    @Test
    func codable() throws {
        let sut = Rectangle(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(Rectangle.self, from: data)

        #expect(sut == result)
    }

    @Test
    func initWithLocationSize() {
        let sut = Rectangle(
            location: .init(x: 1, y: 2),
            size: .init(x: 3, y: 4)
        )

        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 3, y: 4))
    }

    @Test
    func roundedRadius() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.rounded(radius: .init(x: 5, y: 6))

        #expect(result.rectangle == sut)
        #expect(result.radius == .init(x: 5, y: 6))
    }

    @Test
    func roundedRadiusScalar() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = sut.rounded(radius: 5)

        #expect(result.rectangle == sut)
        #expect(result.radius == .init(x: 5, y: 5))
    }
}

// MARK: BoundableType Conformance

extension NRectangleTests {
    @Test
    func bounds() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)

        let result = sut.bounds

        #expect(result.minimum == .init(x: 1, y: 2))
        #expect(result.maximum == .init(x: 4, y: 7))
    }
}

// MARK: VectorAdditive Conformance

extension NRectangleTests {
    @Test
    func zero() {
        let result = Rectangle.zero

        #expect(result.location == .init(x: 0, y: 0))
        #expect(result.size == .init(x: 0, y: 0))
    }

    @Test
    func isSizeZero_zeroArea() {
        let sut = Rectangle(
            location: .init(x: 0, y: 0),
            size: .init(x: 0, y: 0)
        )

        #expect(sut.isSizeZero)
    }

    @Test
    func isSizeZero_zeroWidth() {
        let sut = Rectangle(
            location: .init(x: 0, y: 0),
            size: .init(x: 0, y: 1)
        )

        #expect(!sut.isSizeZero)
    }

    @Test
    func isSizeZero_zeroHeight() {
        let sut = Rectangle(location: .init(x: 0, y: 0), size: .init(x: 1, y: 0))

        #expect(!sut.isSizeZero)
    }

    @Test
    func isSizeZero_nonZeroArea() {
        let sut = Rectangle(location: .init(x: 0, y: 0), size: .init(x: 1, y: 1))

        #expect(!sut.isSizeZero)
    }

    @Test
    func initEmpty() {
        let sut = Rectangle()

        #expect(sut.location == .zero)
        #expect(sut.size == .zero)
    }
}

// MARK: VectorAdditive & VectorComparable Conformance

extension NRectangleTests {
    @Test
    func minimum() {
        let sut = Rectangle(x: 0, y: 1, width: 2, height: 3)

        #expect(sut.minimum == .init(x: 0, y: 1))
    }

    @Test
    func minimum_set() {
        var sut = Rectangle(x: 0, y: 1, width: 2, height: 3)

        sut.minimum = .init(x: -1, y: 0)

        #expect(sut.location == .init(x: -1, y: 0))
        #expect(sut.size == .init(x: 3, y: 4))
    }

    @Test
    func maximum() {
        let sut = Rectangle(x: 0, y: 1, width: 2, height: 3)

        #expect(sut.maximum == .init(x: 2, y: 4))
    }

    @Test
    func maximum_set() {
        var sut = Rectangle(x: 0, y: 1, width: 2, height: 3)

        sut.maximum = .init(x: 4, y: 6)

        #expect(sut.location == .init(x: 0, y: 1))
        #expect(sut.size == .init(x: 4, y: 5))
    }

    @Test
    func asAABB() {
        let sut = Rectangle(x: 0, y: 1, width: 2, height: 3)

        let result = sut.asAABB

        #expect(result == AABB(left: 0, top: 1, right: 2, bottom: 4))
    }

    @Test
    func initWithMinimumMaximum() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 5)
        )

        #expect(sut.location == .init(x: 1, y: 2))
        #expect(sut.size == .init(x: 2, y: 3))
    }
}

// MARK: VectorAdditive & VectorComparable Conformance

extension NRectangleTests {
    @Test
    func isValid() {
        #expect(Rectangle(x: 0, y: 0, width: 0, height: 0).isValid)
        #expect(Rectangle(x: 0, y: 0, width: 0, height: 1).isValid)
        #expect(Rectangle(x: 0, y: 0, width: 1, height: 0).isValid)
        #expect(Rectangle(x: 0, y: 0, width: 1, height: 1).isValid)
        #expect(!Rectangle(x: 0, y: 0, width: -1, height: 0).isValid)
        #expect(!Rectangle(x: 0, y: 0, width: 0, height: -1).isValid)
        #expect(!Rectangle(x: 0, y: 0, width: -1, height: -1).isValid)
    }

    @Test
    func initOfPoints() {
        let result = Rectangle(of: .init(x: -1, y: 3), .init(x: 2, y: -5))

        #expect(result.location == .init(x: -1, y: -5))
        #expect(result.size == .init(x: 3, y: 8))
    }

    @Test
    func initPoints() {
        let result = Rectangle(points: [.init(x: -1, y: 3), .init(x: 2, y: -5)])

        #expect(result.location == .init(x: -1, y: -5))
        #expect(result.size == .init(x: 3, y: 8))
    }

    @Test
    func initPoints_empty() {
        let result = Rectangle(points: [])

        #expect(result.location == .zero)
        #expect(result.size == .zero)
    }

    @Test
    func expandToIncludePoint() {
        var sut = Rectangle.zero

        sut.expand(toInclude: .init(x: -1, y: 2))
        sut.expand(toInclude: .init(x: 3, y: -5))

        #expect(sut.location == .init(x: -1, y: -5))
        #expect(sut.size == .init(x: 4, y: 7))
    }

    @Test
    func expandToIncludePoints() {
        var sut = Rectangle.zero

        sut.expand(toInclude: [.init(x: -1, y: 2), .init(x: 3, y: -5)])

        #expect(sut.location == .init(x: -1, y: -5))
        #expect(sut.size == .init(x: 4, y: 7))
    }

    @Test
    func containsPoint() {
        let sut = Rectangle(x: 0, y: 1, width: 5, height: 7)

        #expect(sut.contains(.init(x: 0, y: 1)))
        #expect(sut.contains(.init(x: 5, y: 1)))
        #expect(sut.contains(.init(x: 5, y: 7)))
        #expect(sut.contains(.init(x: 5, y: 1)))
        #expect(sut.contains(.init(x: 3, y: 3)))
        #expect(!sut.contains(.init(x: -1, y: 1)))
        #expect(!sut.contains(.init(x: 6, y: 1)))
        #expect(!sut.contains(.init(x: 6, y: 7)))
        #expect(!sut.contains(.init(x: 5, y: 0)))
    }
}

// MARK: SelfIntersectableRectangleType Conformance

extension NRectangleTests {
    @Test
    func containsRectangle() {
        let sut = Rectangle(x: 0, y: 1, width: 5, height: 7)

        #expect(sut.contains(Rectangle(x: 1, y: 2, width: 3, height: 4)))
        #expect(!sut.contains(Rectangle(x: -1, y: 2, width: 3, height: 4)))
        #expect(!sut.contains(Rectangle(x: 1, y: -2, width: 3, height: 4)))
        #expect(!sut.contains(Rectangle(x: 1, y: 2, width: 5, height: 4)))
        #expect(!sut.contains(Rectangle(x: 1, y: 2, width: 3, height: 7)))
    }

    @Test
    func containsRectangle_returnsTrueForEqualRectangle() {
        let sut = Rectangle(x: 0, y: 1, width: 5, height: 7)

        #expect(sut.contains(sut))
    }

    @Test
    func intersectsRectangle() {
        let sut = Rectangle(x: 0, y: 0, width: 3, height: 3)

        #expect(sut.intersects(Rectangle(x: -1, y: -1, width: 2, height: 2)))
        #expect(!sut.intersects(Rectangle(x: -3, y: 0, width: 2, height: 2)))
        #expect(!sut.intersects(Rectangle(x: 0, y: -3, width: 2, height: 2)))
        #expect(!sut.intersects(Rectangle(x: 4, y: 0, width: 2, height: 2)))
        #expect(!sut.intersects(Rectangle(x: 0, y: 4, width: 2, height: 2)))
    }

    @Test
    func intersectsRectangle_edgeIntersections() {
        let sut = Rectangle(x: 0, y: 0, width: 3, height: 3)

        #expect(sut.intersects(Rectangle(x: -2, y: -2, width: 2, height: 2)))
        #expect(sut.intersects(Rectangle(x: -2, y: 3, width: 2, height: 2)))
        #expect(sut.intersects(Rectangle(x: 3, y: -2, width: 2, height: 2)))
        #expect(sut.intersects(Rectangle(x: 3, y: 3, width: 2, height: 2)))
    }

    @Test
    func union() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)

        let result = sut.union(.init(x: 7, y: 13, width: 17, height: 19))

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 23, y: 30))
    }

    @Test
    func intersection_sameRectangle_matchesInitialRectangle() {
        let rect = Rectangle(x: 1, y: 2, width: 3, height: 4)

        let result = rect.intersection(rect)

        #expect(result == rect)
    }

    @Test
    func intersection_overlappingRectangle() {
        let rect1 = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Rectangle(x: -1, y: 1, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Rectangle(x: 1, y: 2, width: 1, height: 3))
    }

    @Test
    func intersection_edgeOnly() {
        let rect1 = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Rectangle(x: -2, y: 2, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Rectangle(x: 1, y: 2, width: 0, height: 4))
    }

    @Test
    func intersection_cornerOnly() {
        let rect1 = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Rectangle(x: -2, y: -2, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Rectangle(x: 1, y: 2, width: 0, height: 0))
    }

    @Test
    func intersection_noIntersection() {
        let rect1 = Rectangle(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Rectangle(x: -3, y: -3, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == nil)
    }
}

// MARK: Vector: VectorMultiplicative Conformance

extension NRectangleTests {
    @Test
    func unit() {
        let sut = Rectangle.unit

        #expect(sut.location == .zero)
        #expect(sut.size == .one)
    }

    @Test
    func scaledByVector() {
        let sut = Rectangle(x: 1, y: 2, width: 3, height: 5)

        let result = sut.scaledBy(vector: .init(x: 2, y: 3))

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 6, y: 15))
    }
}

// MARK: - ConvexType Conformance

// MARK: 2D

extension NRectangleTests {
    // MARK: intersects(line:)

    @Test
    func intersectsLine_2d_line() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 2, y1: 9, x2: 15, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_alongEdge_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 3, x2: 1, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_outsideLineLimits_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 9, x2: 1, y2: 8)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_noIntersection_bottom_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 9, x2: 13, y2: 9)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_noIntersection_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 9, y1: 9, x2: 15, y2: 7)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_outsideLineLimits_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 0, y1: 9, x2: 1, y2: 8)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_alongEdge_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 1, y1: 3, x2: 13, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_alongEdge_startsAfterEdge_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 12, y1: 3, x2: 13, y2: 3)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 2, y1: 9, x2: 15, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_intersectsBeforeRayStart_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 2, y1: 10, x2: 15, y2: 11)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_intersectsAfterRayStart_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 0, x2: 1, y2: 1)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_startsWithinRectangle_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 3, y1: 4, x2: 4, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_alongEdge_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 3, x2: 1, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_intersectsBeforeRayStart_returnsFalse() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 2, y1: 10, x2: 15, y2: 11)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_intersectsAfterRayStart_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 0, y1: 0, x2: 1, y2: 1)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_startsWithinRectangle_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 3, y1: 4, x2: 4, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_alongEdge_returnsTrue() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 3, x2: 13, y2: 3)

        #expect(sut.intersects(line: line))
    }

    // MARK: intersection(with:)

    @Test
    func intersectionWith_2d_line_across_horizontal() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 5, x2: 12, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.16666666666666666,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0)
                ),
                .init(
                    normalizedMagnitude: 0.9166666666666666,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_contained_horizontal() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 3, y1: 5, x2: 7, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -0.25,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0)
                ),
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromTop_pointingDown() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 5, y1: 0, x2: 5, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 3.0,
                    point: .init(x: 5.0, y: 3.0),
                    normal: .init(x: 0.0, y: -1.0)
                ),
                .init(
                    normalizedMagnitude: 7.0,
                    point: .init(x: 5.0, y: 7.0),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromTop_pointingUp() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 5, y1: 1, x2: 5, y2: 0)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -6.0,
                    point: .init(x: 5.0, y: 7.0),
                    normal: .init(x: 0.0, y: 1.0)
                ),
                .init(
                    normalizedMagnitude: -2.0,
                    point: .init(x: 5.0, y: 3.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromLeft_pointingRight() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 5, x2: 1, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 11.0,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromLeft_pointingLeft() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 5, x2: 0, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -10.0,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: 1.0, y: 0)
                ),
                .init(
                    normalizedMagnitude: -1.0,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: 1.0, y: 0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromRight_pointingLeft() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 13, y1: 5, x2: 12, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: 1.0, y: 0)
                ),
                .init(
                    normalizedMagnitude: 11.0,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: 1.0, y: 0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromRight_pointingRight() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 5, x2: 13, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -10.0,
                    point: .init(x: 2.0, y: 5.0),
                    normal: .init(x: -1, y: 0)
                ),
                .init(
                    normalizedMagnitude: -1.0,
                    point: .init(x: 11.0, y: 5.0),
                    normal: .init(x: -1, y: 0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromBottom_pointingUp() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 5, y1: 9, x2: 5, y2: 8)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 5.0, y: 7.0),
                    normal: .init(x: 0.0, y: 1.0)
                ),
                .init(
                    normalizedMagnitude: 6.0,
                    point: .init(x: 5.0, y: 3.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_fromBottom_pointingDown() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 5, y1: 8, x2: 5, y2: 9)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: -5.0,
                    point: .init(x: 5.0, y: 3.0),
                    normal: .init(x: 0.0, y: -1.0)
                ),
                .init(
                    normalizedMagnitude: -1.0,
                    point: .init(x: 5.0, y: 7.0),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_outsideLineLimits() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 8, x2: 1, y2: 7)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 2.0, y: 6.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 5.0,
                    point: .init(x: 5.0, y: 3.0),
                    normal: .init(x: 0.0, y: 1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_noIntersection() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 9, y1: 9, x2: 15, y2: 7)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_top_horizontal() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 3, y1: 2, x2: 5, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_left_vertical() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 2, x2: 1, y2: 3)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_right_vertical() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 2, x2: 12, y2: 3)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_bottom_horizontal() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 3, y1: 9, x2: 5, y2: 9)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_bottomRight_horizontal() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 9, x2: 13, y2: 9)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_alongEdge() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 3, x2: 13, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.08333333333333333,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8333333333333334,
                    point: .init(x: 11.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_lineSegment_outsideLineLimits() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 0, y1: 9, x2: 1, y2: 8)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_lineSegment_exitOnly() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 5, y1: 4, x2: 12, y2: 4)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 0.8571428571428571,
                    point: .init(x: 11.0, y: 4.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_lineSegment_endsWithinRectangle() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 2, y1: 4, x2: 5, y2: 4)

        assertEqual(
            sut.intersection(with: line),
            .enter(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: 2.0, y: 4.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_lineSegment_alongEdge() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 3, x2: 13, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.08333333333333333,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8333333333333334,
                    point: .init(x: 11.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_line_contained() {
        let sut = Rectangle(left: 0, top: 0, right: 20, bottom: 20)
        let line = LineSegment2D(start: .one, end: .init(x: 10, y: 10))

        assertEqual(sut.intersection(with: line), .contained)
    }

    @Test
    func intersectionWith_2d_ray() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 2, y1: 9, x2: 15, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.5,
                    point: .init(x: 8.5, y: 7.0),
                    normal: .init(x: 0.0, y: 1.0)
                ),
                .init(
                    normalizedMagnitude: 0.6923076923076923,
                    point: .init(x: 11.0, y: 6.230769230769231),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_ray_intersectsBeforeRayStart() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 10, y1: 10, x2: 15, y2: 11)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_ray_intersectsAfterRayStart() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 0, x2: 1, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 3.0,
                    point: .init(x: 3.0, y: 3.0),
                    normal: .init(x: 0.0, y: -1.0)
                ),
                .init(
                    normalizedMagnitude: 7.0,
                    point: .init(x: 7.0, y: 7.0),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_ray_startsWithinRectangle() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 3, y1: 4, x2: 4, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 3.0,
                    point: .init(x: 6.0, y: 7.0),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_ray_alongEdge() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 3, x2: 1, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 11.0,
                    point: .init(x: 11.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_directionalRay_intersectsBeforeRayStart() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 2, y1: 10, x2: 15, y2: 11)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_directionalRay_intersectsAfterRayStart() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 0, y1: 0, x2: 1, y2: 1)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 4.242640687119286,
                    point: .init(x: 3.0, y: 3.0),
                    normal: .init(x: 0.0, y: -1.0)
                ),
                .init(
                    normalizedMagnitude: 9.899494936611665,
                    point: .init(x: 6.999999999999999, y: 6.999999999999999),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_directionalRay_startsWithinRectangle() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 3, y1: 4, x2: 4, y2: 5)

        assertEqual(
            sut.intersection(with: line),
            .exit(
                .init(
                    normalizedMagnitude: 4.242640687119286,
                    point: .init(x: 6.0, y: 7.0),
                    normal: .init(x: 0.0, y: -1.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_2d_directionalRay_alongEdge() {
        let sut = Rectangle(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 0, y1: 3, x2: 1, y2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 2.0,
                    point: .init(x: 2.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 11.0,
                    point: .init(x: 11.0, y: 3.0),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }

    // MARK: -

    @Test
    func intersectionWith_2d_lineSegment_bug1() {
        // Verify that the intersection point containment check doesn't fail due
        // to rounding errors in the produced intersection points

        let sut = Rectangle(left: 162.5, top: 135.0, right: 237.5, bottom: 165.0)
        let line = LineSegment2D(
            x1: 101.01359554152113, y1: 164.20182144594258,
            x2: 298.9864044584789, y2: 145.79817855405742
        )

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.31058004780984916,
                    point: .init(x: 162.5, y: 158.4860171567055),
                    normal: .init(x: -1.0, y: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.6894199521901508,
                    point: .init(x: 237.50000000000003, y: 151.5139828432945),
                    normal: .init(x: -1.0, y: 0.0)
                )
            )
        )
    }
}

// MARK: 3D

extension NRectangleTests {
    typealias Rectangle3 = NRectangle<Vector3D>

    // MARK: intersects(line:)

    @Test
    func intersectsLine_3d_line_acrossTopQuadrant() {
        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 10, y: 10, z: 10)
        )
        let line = Line3D(x1: -5, y1: 5, z1: 7, x2: 15, y2: 5, z2: 7)

        #expect(sut.intersects(line: line))
    }

    // MARK: intersection(with:)

    // MARK: X - Positive

    @Test
    func intersectionWith_3d_line_acrossTopQuadrant_xPositive() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the top (Y: 10, Z: 7) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: -5, y1: 10, z1: 7, x2: 40, y2: 10, z2: 7)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.1111111111111111,
                    point: .init(x: -2.7755575615628914e-16, y: 10.0, z: 7.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.7777777777777778,
                    point: .init(x: 30.0, y: 10.0, z: 7.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossFarQuadrant_xPositive() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the far (Y: 12, Z: 10) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: -5, y1: 12, z1: 5, x2: 40, y2: 12, z2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.1111111111111111,
                    point: .init(x: -2.7755575615628914e-16, y: 12, z: 5.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.7777777777777778,
                    point: .init(x: 30.0, y: 12, z: 5.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossBottomQuadrant_xPositive() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the bottom (Y: 10, Z: 3) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: -5, y1: 10, z1: 3, x2: 40, y2: 10, z2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.1111111111111111,
                    point: .init(x: -2.7755575615628914e-16, y: 10.0, z: 3.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.7777777777777778,
                    point: .init(x: 30.0, y: 10.0, z: 3.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossNearQuadrant_xPositive() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the near (Y: 7, Z: 10) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: -5, y1: 7, z1: 5, x2: 40, y2: 7, z2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.1111111111111111,
                    point: .init(x: -2.7755575615628914e-16, y: 7, z: 5.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.7777777777777778,
                    point: .init(x: 30.0, y: 7, z: 5.0),
                    normal: .init(x: -1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    // MARK: X - Negative

    @Test
    func intersectionWith_3d_line_acrossTopQuadrant_xNegative() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the top (Y: 10, Z: 7) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: 40, y1: 10, z1: 7, x2: -5, y2: 10, z2: 7)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.2222222222222222,
                    point: .init(x: 30.0, y: 10.0, z: 7.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8888888888888888,
                    point: .init(x: 2.220446049250313e-15, y: 10.0, z: 7.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossFarQuadrant_xNegative() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the far (Y: 12, Z: 10) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: 40, y1: 12, z1: 5, x2: -5, y2: 12, z2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.2222222222222222,
                    point: .init(x: 30.0, y: 12, z: 5.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8888888888888888,
                    point: .init(x: 2.220446049250313e-15, y: 12.0, z: 5.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossBottomQuadrant_xNegative() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the bottom (Y: 10, Z: 3) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: 40, y1: 10, z1: 3, x2: -5, y2: 10, z2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.2222222222222222,
                    point: .init(x: 30.0, y: 10.0, z: 3.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8888888888888888,
                    point: .init(x: 2.220446049250313e-15, y: 10.0, z: 3.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_line_acrossNearQuadrant_xNegative() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the X coordinate through the near (Y: 7, Z: 10) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = Line3D(x1: 40, y1: 7, z1: 5, x2: -5, y2: 7, z2: 5)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.2222222222222222,
                    point: .init(x: 30.0, y: 7.0, z: 5.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.8888888888888888,
                    point: .init(x: 2.220446049250313e-15, y: 7.0, z: 5.0),
                    normal: .init(x: 1.0, y: 0.0, z: 0.0)
                )
            )
        )
    }

    // MARK: Y - Positive - Angled

    @Test
    func intersectionWith_3d_ray_acrossTopQuadrant_yPositiveAngled() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10),
        // along the Y coordinate through the near (X: 20, Z: 7) quadrant, with
        // a downward slope that cuts to the far bottom (X: 20, Z: 3) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = DirectionalRay3D(x1: 20, y1: -5, z1: 7, x2: 20, y2: 25, z2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 5.044248650140519,
                    point: .init(x: 20.0, y: 1.67257683684584e-16, z: 6.333333333333333),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 25.221243250702592,
                    point: .init(x: 20.0, y: 20.0, z: 3.666666666666667),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                )
            )
        )
    }

    @Test
    func intersectionWith_3d_ray_offset_acrossTopQuadrant_yPositiveAngled() {
        // Run a line on a rectangular-shaped Rectangle of dimensions (x30 y20 z10)
        // with an offset from origin of (x2, y3, z4), along the Y coordinate
        // through the near (X: 20, Z: 7) quadrant, with a downward slope that
        // cuts to the bottom far (Y: 17, Z: 4) quadrant.

        let sut = Rectangle3(
            minimum: .init(x: 2, y: 3, z: 4),
            maximum: .init(x: 30, y: 20, z: 10)
        )
        let line = DirectionalRay3D(x1: 20, y1: -5, z1: 7, x2: 20, y2: 25, z2: 3)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 8.070797840224829,
                    point: .init(x: 20.0, y: 2.999999999999999, z: 5.933333333333334),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 22.699118925632334,
                    point: .init(x: 20.0, y: 17.5, z: 4.0),
                    normal: .init(x: 0.0, y: 0.0, z: 1.0)
                )
            )
        )
    }
}

// MARK: SignedDistanceMeasurableType Conformance

extension NRectangleTests {
    @Test
    func signedDistanceTo_center() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: sut.center) == -2.0)
    }

    @Test
    func signedDistanceTo_onEdge_left() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 1, y: 5)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_top() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 3, y: 7)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_right() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 5, y: 5)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_bottom() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 3, y: 2)) == 0.0)
    }

    @Test
    func signedDistanceTo_outside_bottomEdge() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 3, y: 0)) == 2.0)
    }

    @Test
    func signedDistanceTo_outside_rightEdge() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 7, y: 5)) == 2.0)
    }

    @Test
    func signedDistanceTo_outside_bottomLeftEdge() {
        let sut = Rectangle(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 5, y: 7)
        )

        #expect(sut.signedDistance(to: .init(x: 0, y: 0)) == 2.23606797749979)
    }
}
