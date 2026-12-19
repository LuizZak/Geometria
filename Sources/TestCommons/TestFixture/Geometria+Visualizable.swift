import Testing
import MiniP5Printer
import Geometria

extension Vector2: VisualizableGeometricType2 where Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Vector3: VisualizableGeometricType3 where Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension PointNormal: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension PointNormal: VisualizableGeometricType3 where Vector: Vector3Type & VisualizableGeometricType3, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LineIntersectionPointNormal: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LineIntersectionPointNormal: VisualizableGeometricType3 where Vector: Vector3Type & VisualizableGeometricType3, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension ClosedShape2Intersection: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Line2: VisualizableGeometricType2 where Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Line3: VisualizableGeometricType3 where Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LineSegment2: VisualizableGeometricType2 where Scalar: CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LineSegment3: VisualizableGeometricType3 where Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Ray3: VisualizableGeometricType3 where Vector: VectorAdditive, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension DirectionalRay3: VisualizableGeometricType3 where Scalar: CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Circle2: VisualizableGeometricType2 where Vector: Vector2Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension CircleArc2: VisualizableGeometricType2 where Vector: Vector2Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Sphere3: VisualizableGeometricType3 where Vector: Vector3Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension AABB2: VisualizableGeometricType2 where Vector: Vector2Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension AABB3: VisualizableGeometricType3 where Vector: Vector3Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension NRectangle: VisualizableGeometricType3 where Vector: Vector3Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension NSquare: VisualizableGeometricType3 where Vector: Vector3Additive & VectorDivisible, Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension Torus3: VisualizableGeometricType3 where Vector: VectorReal, Scalar: CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LinePolygon: VisualizableGeometricType2 where Vector: Vector2Real, Scalar: CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LinePolygon: VisualizableGeometricType3 where Vector: Vector3Real, Scalar: CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension LineIntersection: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        for intersection in self.intersections {
            intersection.addVisualization2D(to: printer, style: style, sourceLocation: sourceLocation)
        }
    }
}

extension LineIntersection.Intersection: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        pointNormal.addVisualization2D(to: printer, style: style, sourceLocation: sourceLocation)
    }
}

extension PointCloud2: VisualizableGeometricType2 where Vector: Vector2Type & VisualizableGeometricType2, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization2D(to printer: P5Printer, style: BaseP5Printer.Style?, sourceLocation: SourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}

extension PointCloud3: VisualizableGeometricType3 where Vector: Vector3Type & VisualizableGeometricType2, Vector.Scalar: Numeric & CustomStringConvertible {
    public func addVisualization3D(to printer: P5Printer, style: BaseP5Printer.Style?, sourceLocation: SourceLocation) {
        printer.add(self, style: style, sourceLocation: sourceLocation)
    }
}
