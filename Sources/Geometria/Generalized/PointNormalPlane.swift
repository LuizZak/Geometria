/// Represents an infinite plane with a point and a normal.
///
/// In 2D, a plane equates to a line, while in 3D and higher dimensions it
/// equates to a flat 2D plane.
public struct PointNormalPlane<Vector: VectorFloatingPoint>: GeometricType, CustomStringConvertible {
    /// Convenience for `Vector.Scalar`.
    public typealias Scalar = Vector.Scalar

    public var description: String {
        "PointNormalPlane(point: \(point), normal: \(normal))"
    }

    /// A point on this plane.
    public var point: Vector

    /// The normal of the plane's surface.
    @UnitVector public var normal: Vector

    @_transparent
    public init(point: Vector, normal: Vector) {
        self.point = point
        self.normal = normal
    }

    /// Creates a ``PointNormalPlane`` that wraps the given plane object.
    @_transparent
    public init<Plane: PlaneType>(_ plane: Plane) where Plane.Vector == Vector {
        self.init(point: plane.pointOnPlane, normal: plane.normal)
    }
}

extension PointNormalPlane: Sendable where Vector: Sendable { }
extension PointNormalPlane: Equatable where Vector: Equatable { }
extension PointNormalPlane: Hashable where Vector: Hashable { }
extension PointNormalPlane: Encodable where Vector: Encodable { }
extension PointNormalPlane: Decodable where Vector: Decodable { }
extension PointNormalPlane: BitwiseCopyable where Vector: BitwiseCopyable { }

public extension PointNormalPlane {
    /// Returns a ``PointNormal`` value initialized with this plane's parameters.
    @_transparent
    var asPointNormal: PointNormal<Vector> {
        PointNormal(point: point, normal: normal)
    }
}

extension PointNormalPlane: PlaneType {
    @_transparent
    public var pointOnPlane: Vector { point }
}

extension PointNormalPlane: PointProjectablePlaneType {

}

extension PointNormalPlane: LineIntersectablePlaneType {

}
