import Testing
import Geometria

extension AssertionWrapperType {
    public func assertEquals<T: Equatable>(
        _ actual: T,
        _ expected: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        fixture.assertEquals(actual, expected, sourceLocation: sourceLocation)

        if actual != expected {
            visualize()
        }
    }

    public func assertTrue(
        _ actual: Bool,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        fixture.assertTrue(actual, sourceLocation: sourceLocation)

        if actual != true {
            visualize()
        }
    }

    public func assertFalse(
        _ actual: Bool,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        fixture.assertFalse(actual, sourceLocation: sourceLocation)

        if actual != false {
            visualize()
        }
    }
}

// MARK: Intersection assertions

extension AssertionWrapperType where Value: LineIntersectableType, Value.Vector: Vector2FloatingPoint, Value.Vector.Scalar: CustomStringConvertible {
    public func assertIntersections(
        with lineSegment: LineSegment2<Value.Vector>,
        _ expected: LineIntersection<Value.Vector>,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        let intersections = value.intersections(with: lineSegment)

        fixture.assertEquals(intersections, expected, sourceLocation: sourceLocation)

        if intersections != expected {
            visualize()
        }
    }

    public func assertIntersections(
        with lineSegment: LineSegment2<Value.Vector>,
        _ expected: LineIntersection<Value.Vector>,
        sourceLocation: SourceLocation = #_sourceLocation
    ) where Value.Vector: VisualizableGeometricType2 {

        let intersections = value.intersections(with: lineSegment)

        fixture.assertEquals(intersections, expected, sourceLocation: sourceLocation)

        if intersections != expected {
            fixture.add(lineSegment)
            fixture.add(intersections)
            visualize()
        }
    }
}
