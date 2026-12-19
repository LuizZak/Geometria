import Foundation
import Testing
import Geometria
import TestCommons

struct AABBTests {
    typealias Box = AABB2D
    typealias AABB3 = AABB3D

    @Test
    func codable() throws {
        let sut = Box(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 4)
        )
        let encoder = JSONEncoder()
        let decoder = JSONDecoder()

        let data = try encoder.encode(sut)
        let result = try decoder.decode(Box.self, from: data)

        #expect(sut == result)
    }

    @Test
    func initWithMinimumMaximum() {
        let sut = Box(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 4)
        )

        #expect(sut.minimum == .init(x: 1, y: 2))
        #expect(sut.maximum == .init(x: 3, y: 4))
    }

    @Test
    func location() {
        let sut = Box(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 4)
        )

        #expect(sut.location == .init(x: 1, y: 2))
    }
}

// MARK: BoundableType Conformance

extension AABBTests {
    @Test
    func bounds() {
        let sut = Box(
            minimum: .init(x: 1, y: 2),
            maximum: .init(x: 3, y: 6)
        )

        let result = sut.bounds

        #expect(result.minimum == .init(x: 1, y: 2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }
}

// MARK: Equatable Conformance

extension AABBTests {
    @Test
    func equality() {
        #expect(Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ) == Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ))
    }

    @Test
    func unequality() {
        #expect(Box(
                minimum: .init(x: 999, y: 2),
                maximum: .init(x: 3, y: 4)
            ) != Box(minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ))

        #expect(Box(
                minimum: .init(x: 1, y: 999),
                maximum: .init(x: 3, y: 4)
            ) != Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ))

        #expect(Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 999, y: 4)
            ) != Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ))

        #expect(Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 999)
            ) != Box(
                minimum: .init(x: 1, y: 2),
                maximum: .init(x: 3, y: 4)
            ))
    }

    @Test
    func isSizeZero_zeroArea() {
        let sut = Box(minimum: .init(x: 0, y: 0), maximum: .init(x: 0, y: 0))

        #expect(sut.isSizeZero)
    }

    @Test
    func isSizeZero_zeroWidth() {
        let sut = Box(minimum: .init(x: 0, y: 0), maximum: .init(x: 0, y: 1))

        #expect(!sut.isSizeZero)
    }

    @Test
    func isSizeZero_zeroHeight() {
        let sut = Box(minimum: .init(x: 0, y: 0), maximum: .init(x: 1, y: 0))

        #expect(!sut.isSizeZero)
    }

    @Test
    func isSizeZero_nonZeroArea() {
        let sut = Box(minimum: .init(x: 0, y: 0), maximum: .init(x: 1, y: 1))

        #expect(!sut.isSizeZero)
    }
}

// MARK: VectorComparable Conformance

extension AABBTests {
    @Test
    func isValid() {
        #expect(Box(minimum: .zero, maximum: .zero).isValid)
        #expect(Box(minimum: .zero, maximum: .one).isValid)
        #expect(Box(minimum: .zero, maximum: .init(x: 0, y: 1)).isValid)
        #expect(Box(minimum: .zero, maximum: .init(x: 1, y: 0)).isValid)
        #expect(!Box(minimum: .init(x: 0, y: 1), maximum: .zero).isValid)
        #expect(!Box(minimum: .init(x: 1, y: 0), maximum: .zero).isValid)
        #expect(!Box(minimum: .one, maximum: .zero).isValid)
    }

    @Test
    func initOfPoints_2Points() {
        let result = Box(of: .init(x: -5, y: 6), .init(x: 3, y: -2))

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }

    @Test
    func initOfPoints_3Points() {
        let result =
        Box(of: .init(x: -5, y: 4),
            .init(x: 3, y: -2),
            .init(x: 2, y: 6)
        )

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }

    @Test
    func initOfPoints_4Points() {
        let result =
        Box(of: .init(x: -5, y: 4),
            .init(x: 3, y: -2),
            .init(x: 1, y: 3),
            .init(x: 2, y: 6)
        )

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }

    @Test
    func expandToIncludePoint() {
        var sut = Box.zero

        sut.expand(toInclude: .init(x: -1, y: 2))
        sut.expand(toInclude: .init(x: 3, y: -5))

        #expect(sut.minimum == .init(x: -1, y: -5))
        #expect(sut.maximum == .init(x: 3, y: 2))
    }

    @Test
    func expandToIncludePoints() {
        var sut = Box.zero

        sut.expand(toInclude: [.init(x: -1, y: 2), .init(x: 3, y: -5)])

        #expect(sut.minimum == .init(x: -1, y: -5))
        #expect(sut.maximum == .init(x: 3, y: 2))
    }

    @Test
    func clamp_outOfBounds() {
        let sut = Box(minimum: .init(x: 2, y: 3), maximum: .init(x: 7, y: 11))

        #expect(sut.clamp(.init(x: 0, y: 0)) == .init(x: 2, y: 3))
        #expect(sut.clamp(.init(x: 12, y: 12)) == .init(x: 7, y: 11))
        #expect(sut.clamp(.init(x: 0, y: 5)) == .init(x: 2, y: 5))
        #expect(sut.clamp(.init(x: 5, y: 1)) == .init(x: 5, y: 3))
    }

    @Test
    func clamp_withinBounds() {
        let sut = Box(minimum: .init(x: 2, y: 3), maximum: .init(x: 7, y: 11))

        #expect(sut.clamp(.init(x: 3, y: 5)) == .init(x: 3, y: 5))
    }

    @Test
    func containsPoint() {
        let sut = Box(minimum: .init(x: 0, y: 1), maximum: .init(x: 5, y: 8))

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

extension AABBTests {
    @Test
    func containsAABB() {
        let sut = Box(x: 0, y: 1, width: 5, height: 7)

        #expect(sut.contains(Box(x: 1, y: 2, width: 3, height: 4)))
        #expect(!sut.contains(Box(x: -1, y: 2, width: 3, height: 4)))
        #expect(!sut.contains(Box(x: 1, y: -2, width: 3, height: 4)))
        #expect(!sut.contains(Box(x: 1, y: 2, width: 5, height: 4)))
        #expect(!sut.contains(Box(x: 1, y: 2, width: 3, height: 7)))
    }

    @Test
    func containsAABB_returnsTrueForEqualBox() {
        let sut = Box(x: 0, y: 1, width: 5, height: 7)

        #expect(sut.contains(sut))
    }

    @Test
    func intersectsAABB() {
        let sut = Box(x: 0, y: 0, width: 3, height: 3)

        #expect(sut.intersects(Box(x: -1, y: -1, width: 2, height: 2)))
        #expect(!sut.intersects(Box(x: -3, y: 0, width: 2, height: 2)))
        #expect(!sut.intersects(Box(x: 0, y: -3, width: 2, height: 2)))
        #expect(!sut.intersects(Box(x: 4, y: 0, width: 2, height: 2)))
        #expect(!sut.intersects(Box(x: 0, y: 4, width: 2, height: 2)))
    }

    @Test
    func intersectsAABB_edgeIntersections() {
        let sut = Box(x: 0, y: 0, width: 3, height: 3)

        #expect(sut.intersects(Box(x: -2, y: -2, width: 2, height: 2)))
        #expect(sut.intersects(Box(x: -2, y: 3, width: 2, height: 2)))
        #expect(sut.intersects(Box(x: 3, y: -2, width: 2, height: 2)))
        #expect(sut.intersects(Box(x: 3, y: 3, width: 2, height: 2)))
    }

    @Test
    func union() {
        let sut = Box(x: 1, y: 2, width: 3, height: 5)

        let result = sut.union(.init(x: 7, y: 13, width: 17, height: 19))

        #expect(result.location == .init(x: 1, y: 2))
        #expect(result.size == .init(x: 23, y: 30))
    }

    @Test
    func intersection_sameAABB() {
        let rect = Box(x: 1, y: 2, width: 3, height: 4)

        let result = rect.intersection(rect)

        #expect(result == rect)
    }

    @Test
    func intersection_overlappingAABB() {
        let rect1 = Box(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Box(x: -1, y: 1, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Box(x: 1, y: 2, width: 1, height: 3))
    }

    @Test
    func intersection_edgeOnly() {
        let rect1 = Box(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Box(x: -2, y: 2, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Box(x: 1, y: 2, width: 0, height: 4))
    }

    @Test
    func intersection_cornerOnly() {
        let rect1 = Box(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Box(x: -2, y: -2, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == Box(x: 1, y: 2, width: 0, height: 0))
    }

    @Test
    func intersection_noIntersection() {
        let rect1 = Box(x: 1, y: 2, width: 3, height: 4)
        let rect2 = Box(x: -3, y: -3, width: 3, height: 4)

        let result = rect1.intersection(rect2)

        #expect(result == nil)
    }
}

// MARK: VectorAdditive Conformance

extension AABBTests {
    @Test
    func size() {
        let sut = Box(minimum: .init(x: 0, y: 1), maximum: .init(x: 2, y: 4))

        #expect(sut.size == .init(x: 2, y: 3))
    }

    @Test
    func isZero() {
        #expect(Box(minimum: .zero, maximum: .zero).isZero)
        #expect(!Box(minimum: .zero, maximum: .one).isZero)
        #expect(!Box(minimum: .zero, maximum: .init(x: 0, y: 1)).isZero)
        #expect(!Box(minimum: .zero, maximum: .init(x: 1, y: 0)).isZero)
        #expect(!Box(minimum: .init(x: 0, y: 1), maximum: .zero).isZero)
        #expect(!Box(minimum: .init(x: 1, y: 0), maximum: .zero).isZero)
        #expect(!Box(minimum: .one, maximum: .zero).isZero)
    }

    @Test
    func asRectangle() {
        let sut = Box(minimum: .init(x: 0, y: 1), maximum: .init(x: 2, y: 4))

        let result = sut.asRectangle

        #expect(result == NRectangle(x: 0, y: 1, width: 2, height: 3))
    }

    @Test
    func initEmpty() {
        let sut = Box()

        #expect(sut.minimum == .zero)
        #expect(sut.maximum == .zero)
    }

    @Test
    func initWithLocationSize() {
        let sut = Box(location: .init(x: 1, y: 2), size: .init(x: 3, y: 4))

        #expect(sut.minimum == .init(x: 1, y: 2))
        #expect(sut.maximum == .init(x: 4, y: 6))
    }
}

// MARK: VectorAdditive & VectorComparable Conformance

extension AABBTests {
    @Test
    func initOfPoints_variadic() {
        let result =
            Box(of:
                .init(x: -5, y: 4),
                .init(x: 3, y: -2),
                .init(x: 1, y: 3),
                .init(x: 2, y: 1),
                .init(x: 2, y: 6)
            )

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }

    @Test
    func initPoints() {
        let result = Box(points: [
            .init(x: -5, y: 4),
            .init(x: 3, y: -2),
            .init(x: 1, y: 3),
            .init(x: 2, y: 1),
            .init(x: 2, y: 6),
        ])

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 3, y: 6))
    }

    @Test
    func initPoints_empty() {
        let result = Box(points: [])

        #expect(result.minimum == .zero)
        #expect(result.maximum == .zero)
    }

    @Test
    func initAABBs() {
        let aabb1 = Box(
            minimum: .init(x: -5, y: -2),
            maximum: .init(x: 3, y: 4)
        )
        let aabb2 = Box(
            minimum: .init(x: 1, y: 1),
            maximum: .init(x: 2, y: 12)
        )
        let aabb3 = Box(
            minimum: .init(x: 2, y: 6),
            maximum: .init(x: 7, y: 3)
        )

        let result = Box(aabbs: [aabb1, aabb2, aabb3])

        #expect(result.minimum == .init(x: -5, y: -2))
        #expect(result.maximum == .init(x: 7, y: 12))
    }

    @Test
    func initAABBs_singleAABB() {
        let aabb1 = Box(
            minimum: .init(x: -25, y: -16),
            maximum: .init(x: -15, y: -20)
        )

        let result = Box(aabbs: [aabb1])

        #expect(result.minimum == .init(x: -25, y: -20))
        #expect(result.maximum == .init(x: -15, y: -16))
    }

    @Test
    func initAABBs_empty() {
        let result = Box(aabbs: [])

        #expect(result.minimum == .zero)
        #expect(result.maximum == .zero)
    }
}

// MARK: Vector: VectorMultiplicative Tests

extension AABBTests {
    @Test
    func unit() {
        let sut = Box.unit

        #expect(sut.minimum == .zero)
        #expect(sut.maximum == .one)
    }
}

// MARK: DivisibleRectangleType where Vector: VectorDivisible & VectorComparable Tests

extension AABBTests {
    @Test
    func subdivided_2D() {
        TestFixture.beginFixture(lineScale: 5, renderScale: 20) { fixture in
            let sut = Box(
                minimum: .init(x: -5, y: -2),
                maximum: .init(x: 7, y: 12)
            )

            fixture.add(sut)

            let result = sut.subdivided()

            fixture.assertEquals(result, [
                .init(minimum: .init(x: -5.0, y: -2.0), maximum: .init(x: 1.0, y: 5.0)),
                .init(minimum: .init(x: 1.0, y: -2.0), maximum: .init(x: 7.0, y: 5.0)),
                .init(minimum: .init(x: -5.0, y: 5.0), maximum: .init(x: 1.0, y: 12.0)),
                .init(minimum: .init(x: 1.0, y: 5.0), maximum: .init(x: 7.0, y: 12.0)),
            ])
        }
    }

    @Test
    func subdivided_3D() {
        TestFixture.beginFixture(lineScale: 1.0, renderScale: 20.0) { fixture in
            let sut = AABB3(
                minimum: .init(x: -5, y: -2, z: -1),
                maximum: .init(x: 7, y: 12, z: 10)
            )

            fixture.add(sut)

            let result = sut.subdivided()

            fixture.assertEquals(result, [
                AABB3(minimum: .init(x: -5.0, y: -2.0, z: -1.0), maximum: .init(x: 1.0, y: 5.0, z: 4.5)),
                AABB3(minimum: .init(x: 1.0, y: -2.0, z: -1.0), maximum: .init(x: 7.0, y: 5.0, z: 4.5)),
                AABB3(minimum: .init(x: -5.0, y: 5.0, z: -1.0), maximum: .init(x: 1.0, y: 12.0, z: 4.5)),
                AABB3(minimum: .init(x: 1.0, y: 5.0, z: -1.0), maximum: .init(x: 7.0, y: 12.0, z: 4.5)),
                AABB3(minimum: .init(x: -5.0, y: -2.0, z: 4.5), maximum: .init(x: 1.0, y: 5.0, z: 10.0)),
                AABB3(minimum: .init(x: 1.0, y: -2.0, z: 4.5), maximum: .init(x: 7.0, y: 5.0, z: 10.0)),
                AABB3(minimum: .init(x: -5.0, y: 5.0, z: 4.5), maximum: .init(x: 1.0, y: 12.0, z: 10.0)),
                AABB3(minimum: .init(x: 1.0, y: 5.0, z: 4.5), maximum: .init(x: 7.0, y: 12.0, z: 10.0)),
            ])
        }
    }
}

// MARK: - ConvexType Conformance

// MARK: 2D

extension AABBTests {
    // MARK: intersects(line:)

    @Test
    func intersectsLine_2d_line() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 2, y1: 9, x2: 15, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_alongEdge_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 3, x2: 1, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_outsideLineLimits_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 0, y1: 9, x2: 1, y2: 8)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_noIntersection_bottom_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 9, x2: 13, y2: 9)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_line_noIntersection_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 9, y1: 9, x2: 15, y2: 7)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_outsideLineLimits_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 0, y1: 9, x2: 1, y2: 8)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_alongEdge_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 1, y1: 3, x2: 13, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_lineSegment_alongEdge_startsAfterEdge_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 12, y1: 3, x2: 13, y2: 3)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 2, y1: 9, x2: 15, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_intersectsBeforeRayStart_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 2, y1: 10, x2: 15, y2: 11)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_intersectsAfterRayStart_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 0, x2: 1, y2: 1)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_startsWithinAABB_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 3, y1: 4, x2: 4, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_ray_alongEdge_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 0, y1: 3, x2: 1, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_intersectsBeforeRayStart_returnsFalse() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 2, y1: 10, x2: 15, y2: 11)

        #expect(!sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_intersectsAfterRayStart_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 0, y1: 0, x2: 1, y2: 1)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_startsWithinAABB_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 3, y1: 4, x2: 4, y2: 5)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_directionalRay_alongEdge_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 1, y1: 3, x2: 13, y2: 3)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_2d_fullyContained_returnsTrue() {
        let sut = Box(left: 2, top: 3, right: 13, bottom: 17)
        let line = LineSegment2D(x1: 3, y1: 4, x2: 5, y2: 6)

        #expect(sut.intersects(line: line))
    }

    // MARK: intersection(with:)

    @Test
    func intersectionWith_2d_line_across_horizontal() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 9, y1: 9, x2: 15, y2: 7)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_top_horizontal() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 3, y1: 2, x2: 5, y2: 2)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_top_horizontal_long_line() {
        let sut = Box(left: 2, top: 3, right: 4, bottom: 7)
        let line = Line2D(x1: -50, y1: 2.5, x2: 50, y2: 2.5)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_left_vertical() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 1, y1: 2, x2: 1, y2: 3)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_right_vertical() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 2, x2: 12, y2: 3)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_bottom_horizontal() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 3, y1: 9, x2: 5, y2: 9)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_noIntersection_bottomRight_horizontal() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Line2D(x1: 12, y1: 9, x2: 13, y2: 9)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_line_alongEdge() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = LineSegment2D(x1: 0, y1: 9, x2: 1, y2: 8)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_lineSegment_exitOnly() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
    func intersectionWith_2d_lineSegment_endsWithinAABB() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 0, top: 0, right: 20, bottom: 20)
        let line = LineSegment2D(start: .one, end: .init(x: 10, y: 10))

        assertEqual(sut.intersection(with: line), .contained)
    }

    @Test
    func intersectionWith_2d_ray() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = Ray2D(x1: 10, y1: 10, x2: 15, y2: 11)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_ray_intersectsAfterRayStart() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
    func intersectionWith_2d_ray_startsWithinAABB() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
        let line = DirectionalRay2D(x1: 2, y1: 10, x2: 15, y2: 11)

        assertEqual(sut.intersection(with: line), .noIntersection)
    }

    @Test
    func intersectionWith_2d_directionalRay_intersectsAfterRayStart() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
    func intersectionWith_2d_directionalRay_startsWithinAABB() {
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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
        let sut = Box(left: 2, top: 3, right: 11, bottom: 7)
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

        let sut = Box(left: 162.5, top: 135.0, right: 237.5, bottom: 165.0)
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

extension AABBTests {
    // MARK: intersects(line:)

    @Test
    func intersectsLine_3d_line_acrossTopQuadrant() {
        let sut = AABB3(
            minimum: .init(x: 0, y: 0, z: 0),
            maximum: .init(x: 10, y: 10, z: 10)
        )
        let line = Line3D(x1: -5, y1: 5, z1: 7, x2: 15, y2: 5, z2: 7)

        #expect(sut.intersects(line: line))
    }

    @Test
    func intersectsLine_3d_line_zeroDepth_headOn() {
        let sut = AABB3(
            minimum: .init(x: 0, y: 5, z: 0),
            maximum: .init(x: 10, y: 5, z: 10)
        )
        let line = Line3D(x1: 5, y1: -5, z1: 7, x2: 5, y2: 5, z2: 7)

        #expect(sut.intersects(line: line))
    }

    // MARK: intersection(with:)

    // MARK: X - Positive

    @Test
    func intersectionWith_3d_line_acrossTopQuadrant_xPositive() {
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the top (Y: 10, Z: 7) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the far (Y: 12, Z: 10) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the bottom (Y: 10, Z: 3) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the near (Y: 7, Z: 10) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the top (Y: 10, Z: 7) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the far (Y: 12, Z: 10) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the bottom (Y: 10, Z: 3) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the X coordinate through the near (Y: 7, Z: 10) quadrant.

        let sut = AABB3(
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

    // MARK: Y - Positive - Zero-depth AABB

    @Test
    func intersectionWith_3d_line_zeroDepth_headOn() {
        let sut = AABB3(
            minimum: .init(x: 0, y: 5, z: 0),
            maximum: .init(x: 10, y: 5, z: 10)
        )
        let line = Line3D(x1: 5, y1: -5, z1: 7, x2: 5, y2: 5, z2: 7)

        assertEqual(
            sut.intersection(with: line),
            .enterExit(
                .init(
                    normalizedMagnitude: 1.0,
                    point: .init(x: 5.0, y: 5.0, z: 7.0),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 1.0,
                    point: .init(x: 5.0, y: 5.0, z: 7.0),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                )
            )
        )
    }

    // MARK: Y - Positive - Angled

    @Test
    func intersectionWith_3d_ray_acrossTopQuadrant_yPositiveAngled() {
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10),
        // along the Y coordinate through the near (X: 20, Z: 7) quadrant, with
        // a downward slope that cuts to the far bottom (X: 20, Z: 3) quadrant.

        let sut = AABB3(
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
        // Run a line on a rectangular-shaped AABB of dimensions (x30 y20 z10)
        // with an offset from origin of (x2, y3, z4), along the Y coordinate
        // through the near (X: 20, Z: 7) quadrant, with a downward slope that
        // cuts to the bottom far (Y: 17, Z: 4) quadrant.

        let sut = AABB3(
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

    #if ENABLE_SIMD
    #if canImport(simd)

    @Test
    func intersectionWith_3d_ray_normalBug1() {
        // From GeometriaApp commit 8bf1b3021ef3fd133c46ca6c3e959c90a84df2f5
        // at pixel coord: (x: 174, y: 160)
        // Original AABB:
        // AABB(minimum: .init(x: -20.0, y: 110.0, z: 80.0),
        //      maximum: .init(x: 60.0, y: 90.0, z: 95.0))
        //
        // Issue turned out to be the inverted Y min-max axis above, but we leave
        // the test here to reference it in the future just in case.
        //
        typealias Vector = SIMD3<Double>

        let sut = AABB<Vector>(
            minimum: .init(x: -20.0, y: 90.0, z: 80.0),
            maximum: .init(x: 60.0, y: 110.0, z: 95.0)
        )
        let ray = DirectionalRay<Vector>(
            start: .init(x: -7.8, y: 0.0, z: 87.0),
            direction: .init(
                x: -0.08629543594487392,
                y: 0.995716568594699,
                z: -0.03319055228648997
            )
        )

        assertEqual(
            sut.intersection(with: ray),
            .enterExit(
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: -15.6, y: 90.0, z: 84.0),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                ),
                .init(
                    normalizedMagnitude: 0.0,
                    point: .init(x: -17.333333333333332, y: 110.0, z: 83.33333333333333),
                    normal: .init(x: 0.0, y: -1.0, z: 0.0)
                )
            )
        )
    }

    #endif // #if canImport(simd)
    #endif // #if ENABLE_SIMD
}

// MARK: SignedDistanceMeasurableType Conformance

extension AABBTests {
    @Test
    func signedDistanceTo_center() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: sut.center) == -2.0)
    }

    @Test
    func signedDistanceTo_onEdge_left() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 1, y: 5)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_top() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 3, y: 7)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_right() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 5, y: 5)) == 0.0)
    }

    @Test
    func signedDistanceTo_onEdge_bottom() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 3, y: 2)) == 0.0)
    }

    @Test
    func signedDistanceTo_outside_bottomEdge() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 3, y: 0)) == 2.0)
    }

    @Test
    func signedDistanceTo_outside_rightEdge() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 7, y: 5)) == 2.0)
    }

    @Test
    func signedDistanceTo_outside_bottomLeftEdge() {
        let sut = Box(minimum: .init(x: 1, y: 2), maximum: .init(x: 5, y: 7))

        #expect(sut.signedDistance(to: .init(x: 0, y: 0)) == 2.23606797749979)
    }
}
