import Testing
import Geometria
import TestCommons

@testable import GeometriaAlgorithms

struct KDTreeTests {
    @Test
    func init_empty_2D() {
        let points: [Vector2D] = []

        let sut = KDTree(elements: points)

        #expect(sut.count == 0)
        SequenceAsserter
            .forSet(
                actual: sut.elements()
            ).assert(
                equals: points
            )
    }

    @Test
    func init_fourPointPartition_2D() {
        let points: [Vector2D] = [
            .init(x: -50, y: -50),
            .init(x: -50, y: 50),
            .init(x: 50, y: -50),
            .init(x: 50, y: 50),
        ]

        let sut = KDTree(elements: points)

        #expect(sut.count == 4)
        SequenceAsserter
            .forSet(
                actual: sut.elements()
            ).assert(
                equals: points
            )
    }

    @Test
    func subdivisionPaths_pointCloudPartition_2D() {
        let points = makePointCloud(count: 10)
        let sut = KDTree(elements: points)

        let paths = sut.subdivisionPaths()

        SequenceAsserter
            .forSet(
                actual: paths
            ).assert(
                equals: [
                    .root,
                    .root.left,
                    .root.right,
                    .root.left.left,
                    .root.left.right,
                    .root.right.left,
                    .root.right.right,
                    .root.left.left.left,
                    .root.left.right.left,
                    .root.right.left.left,
                ]
            )
    }

    @Test
    func subdivisionPathForInserting_pointCloud_2D() {
        let points = makePointCloud(count: 10)
        let sut = KDTree(elements: points)

        let path = sut.subdivisionPath(forInserting: Vector2D(x: 20, y: 15))

        #expect(path == .root.right.left.right)
    }

    @Test
    func subdivisionPath_reversed() {
        let sut = KDTree<Vector2D>
            .SubdivisionPath
            .root.right.left.left

        let result = sut.reversed

        #expect(result == .right(.left(.left(.self))))
    }

    @Test
    func insert_pointCloudPartition_2D() {
        let points = makePointCloud(count: 10)
        var sut = KDTree<Vector2D>(elements: [])

        for point in points {
            sut.insert(point)
        }

        assertIsValid(sut)
        #expect(sut.count == points.count)
        SequenceAsserter
            .forSet(
                actual: sut.elements()
            ).assert(
                equals: points
            )
    }

    @Test
    func remove_updatesTotalItemCount() {
        let points: [Vector2D] = [
            Vector2D(x: 0, y: 0),
            Vector2D(x: -1, y: 0),
            Vector2D(x: 0, y: -1),
        ]
        var sut = KDTree(elements: points)

        sut.remove(Vector2D(x: -1, y: 0))

        #expect(sut.count == 2)
    }

    @Test
    func remove_pointCloudPartition_2D() {
        let points = makePointCloud(count: 50)
        var sut = KDTree(elements: points)

        for point in points[..<25] {
            sut.remove(point)
        }

        assertIsValid(sut)
        for point in sut.elements() {
            #expect(sut.nearestNeighbor(to: point) == point)
        }
    }

    @Test
    func remove_repeatedElement() {
        let points = makePointCloud(count: 50)
        var sut = KDTree(elements: points)
        for point in points {
            sut.insert(point)
        }

        for point in points[..<25] {
            sut.remove(point)
        }

        assertIsValid(sut)
        for point in sut.elements() {
            #expect(sut.nearestNeighbor(to: point) == point)
        }
    }

    @Test
    func nearestNeighbor_pointCloudPartition_2D_identitySearch() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        for point in points {
            #expect(sut.nearestNeighbor(to: point) == point)
        }
    }

    @Test
    func nearestNeighbor_pointCloudPartition_2D_randomSampling() {
        let totalPoints = makePointCloud(count: 500)
        let points = totalPoints[..<(totalPoints.count / 2)]
        let searchPoints = totalPoints[(totalPoints.count / 2)...]
        let sut = KDTree<Vector2D>(elements: points)

        for (i, searchPoint) in searchPoints.enumerated() {
            let actual = sut.nearestNeighbor(to: searchPoint)
            let expected = closestPointBruteForce(to: searchPoint, in: points)
            #expect(
                actual == expected,
                "index: \(i) search point: \(searchPoint) actual distance: \(searchPoint.distance(to: actual!)) expected: \(searchPoint.distance(to: expected))"
            )
        }
    }

    @Test
    func nearestNeighbors_pointCloudPartition_2D_randomSampling() {
        let totalPoints = makePointCloud(count: 500)
        let points = totalPoints[..<(totalPoints.count / 2)]
        let searchPoints = totalPoints[(totalPoints.count / 2)...]
        let sut = KDTree<Vector2D>(elements: points)

        for (i, searchPoint) in searchPoints.enumerated() {
            let distanceSquared = 5.0
            let actual = sut.nearestNeighbors(
                to: searchPoint,
                distanceSquared: distanceSquared
            )
            let expected = closestPointsBruteForce(
                to: searchPoint,
                distanceSquared: distanceSquared,
                in: points
            )

            #expect(
                Set(actual) == Set(expected),
                "index: \(i) search point: \(searchPoint)"
            )
        }
    }

    // MARK: - Collection conformance

    @Test
    func collectionConformance_indices() throws {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)
        let expected = try #require(sut.root?.availableElementPaths())

        let result = Array(sut.indices)

        #expect(result.map(\.path) == expected)
    }

    @Test
    func collectionConformance_startIndex() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut.startIndex == .init(path: .self))
    }

    @Test
    func collectionConformance_endIndex() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut.endIndex == .init(path: .right(.right(.right(.right(.left(.left(.self))))))))
    }

    @Test
    func collectionConformance_indexAfter() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut.index(after: sut.startIndex) == .init(path: .left(.self)))
    }

    @Test
    func collectionConformance_index_offsetBy_25() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut.index(sut.startIndex, offsetBy: 25) == .init(path: .left(.right(.right(.right(.left(.self)))))))
    }

    @Test
    func collectionConformance_index_offsetBy_50() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut.index(sut.startIndex, offsetBy: 50) == .init(path: .right(.right(.right(.right(.left(.left(.self))))))))
    }

    @Test
    func collectionConformance_subscript() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(sut[.init(path: .left(.left(.left(.right(.left(.self))))))] == points[0])
    }

    @Test
    func collectionConformance_sequenceProtocol() {
        let points = makePointCloud(count: 50)
        let sut = KDTree<Vector2D>(elements: points)

        #expect(Set(sut) == Set(points))
    }

    // MARK: - Performance tests

    @Test(.enabled(if: isRelease()))
    func performance_nearestNeighbor_pointCloudPartition_2D_randomSampling() {
        let totalPoints = makePointCloud(count: 10_000)
        let points = totalPoints[..<(totalPoints.count / 2)]
        let searchPoints = totalPoints[(totalPoints.count / 2)...]
        let sut = KDTree<Vector2D>(elements: points)

        measure {
            for searchPoint in searchPoints {
                _=sut.nearestNeighbor(to: searchPoint)
            }
        }
    }

    @Test(.enabled(if: isRelease()))
    func performance_init_pointCloudPartition_2D() {
        let points = makePointCloud(count: 2_000)

        measure {
            _=KDTree<Vector2D>(elements: points)
        }
    }
}

private func closestPointBruteForce<C: Collection<Vector2D>>(
    to point: Vector2D,
    in list: C
) -> Vector2D {
    list.min(by: {
        $0.distanceSquared(to: point) < $1.distanceSquared(to: point)
    }) ?? point
}

private func closestPointsBruteForce<C: Collection<Vector2D>>(
    to point: Vector2D,
    distanceSquared: Double,
    in list: C
) -> [Vector2D] {
    list.filter({
        $0.distanceSquared(to: point) <= distanceSquared
    })
}

private func makePointCloud(count: Int) -> [Vector2D] {
    var rng = MersenneTwister(seed: 0x123)

    func randomPoint() -> Vector2D {
        let recenter = Vector2D(
            x: 12,
            y: 20
        )
        let scaling = Vector2D(
            x: 1.1,
            y: 0.9
        )

        let vec = Vector2D(
            x: .random(in: (-100..<100), using: &rng),
            y: .random(in: (-100..<100), using: &rng)
        )

        return (vec - recenter) * scaling + recenter
    }

    return (0..<count).map { _ in
        randomPoint()
    }
}

private func assertIsValid(
    _ tree: KDTree<Vector2D>,
    sourceLocation: SourceLocation = #_sourceLocation
) {
    guard let root = tree.root else {
        return
    }

    var isValid = true
    root.applyToTreeBreadthFirst { subdivision in
        let element = subdivision.element
        let dimension = subdivision.dimension

        if let left = subdivision.left {
            isValid = isValid && left.element[dimension] <= element[dimension]
        }
        if let right = subdivision.right {
            isValid = isValid && right.element[dimension] >= element[dimension]
        }
    }

    #expect(isValid, "KDTree is not valid: Elements are not subdivided by their dimensions", sourceLocation: sourceLocation)
}
