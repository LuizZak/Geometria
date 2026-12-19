import Foundation
import Testing
import Geometria

// MARK: Collection equality

/// Asserts that two collection of items contains the same set of `T` values the
/// same number of times.
public func assertEqualUnordered<T>(
    _ lhs: some Collection<T>,
    _ rhs: some Collection<T>,
    compare: (T, T) -> Bool,
    message: @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) {

    if lhs.count != rhs.count {
        Issue.record(
            Comment(stringLiteral: "\(message()) lhs.count != rhs.count (\(lhs.count) != \(rhs.count)) lhs: \(lhs) rhs: \(rhs)".trimmingCharacters(in: .whitespaces)),
            sourceLocation: sourceLocation
        )
        return
    }

    let signal: (String) -> Void = {
        Issue.record(
            Comment(stringLiteral: "\($0) lhs != rhs (\(lhs) != \(rhs))".trimmingCharacters(in: .whitespaces)),
            sourceLocation: sourceLocation
        )
    }

    var remaining = Array(lhs)
    for item in rhs {
        if let nextIndex = remaining.firstIndex(where: { compare($0, item) }) {
            remaining.remove(at: nextIndex)
        } else {
            return signal("Found unmatched rhs element \(item) \(message())")
        }
    }

    if !remaining.isEmpty {
        signal("Found unmatched lhs elements \(remaining) \(message())")
    }
}

// MARK: FloatingPoint equality

@discardableResult
public func assertEqual<T: FloatingPoint>(
    _ v1: T,
    _ v2: T,
    accuracy: T? = nil,
    _ messagePrefix: @escaping @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool {

    if let accuracy = accuracy {
        #expect(abs(v1 - v2) <= accuracy, "\(messagePrefix())", sourceLocation: sourceLocation)

        return v1.isApproximatelyEqual(to: v2, absoluteTolerance: accuracy)
    } else {
        #expect(v1 == v2, "\(messagePrefix())", sourceLocation: sourceLocation)

        return v1 == v2
    }
}

@discardableResult
public func areEqual<T: FloatingPoint>(
    _ v1: T,
    _ v2: T,
    accuracy: T? = nil
) -> Bool {

    if let accuracy = accuracy {
        return v1.isApproximatelyEqual(to: v2, absoluteTolerance: accuracy)
    } else {
        return v1 == v2
    }
}

// MARK: Angle

@discardableResult
public func assertEqual<T: FloatingPoint>(
    _ v1: Angle<T>,
    _ v2: Angle<T>,
    accuracy: T? = nil,
    _ messagePrefix: @escaping @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool {

    if let accuracy = accuracy {
        #expect(abs(v1.radians - v2.radians) < accuracy, "\(messagePrefix())", sourceLocation: sourceLocation)

        return v1.radians.isApproximatelyEqual(to: v2.radians, absoluteTolerance: accuracy)
    } else {
        #expect(v1.radians == v2.radians, "\(messagePrefix())", sourceLocation: sourceLocation)

        return v1.radians == v2.radians
    }
}

@discardableResult
public func areEqual<T: FloatingPoint>(
    _ v1: Angle<T>,
    _ v2: Angle<T>,
    accuracy: T? = nil
) -> Bool {

    if let accuracy = accuracy {
        return v1.radians.isApproximatelyEqual(to: v2.radians, absoluteTolerance: accuracy)
    } else {
        return v1.radians == v2.radians
    }
}

// MARK: Vector equality

@discardableResult
public func assertEqual<V: Vector2Type>(
    _ vec1: V,
    _ vec2: V,
    accuracy: V.Scalar,
    messagePrefix: @escaping @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where V.Scalar: FloatingPoint {

    assertEqual(vec1.x, vec2.x, accuracy: accuracy, "\(messagePrefix())x", sourceLocation: sourceLocation) &&
    assertEqual(vec1.y, vec2.y, accuracy: accuracy, "\(messagePrefix())y", sourceLocation: sourceLocation)
}

@discardableResult
public func areEqual<V: Vector2Type>(
    _ vec1: V,
    _ vec2: V,
    accuracy: V.Scalar
) -> Bool where V.Scalar: FloatingPoint {

    areEqual(vec1.x, vec2.x, accuracy: accuracy) &&
    areEqual(vec1.y, vec2.y, accuracy: accuracy)
}

@discardableResult
public func assertEqual<V: Vector3Type>(
    _ vec1: V,
    _ vec2: V,
    accuracy: V.Scalar,
    messagePrefix: @escaping @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where V.Scalar: FloatingPoint {

    assertEqual(vec1.x, vec2.x, accuracy: accuracy, "\(messagePrefix())x", sourceLocation: sourceLocation) &&
    assertEqual(vec1.y, vec2.y, accuracy: accuracy, "\(messagePrefix())y", sourceLocation: sourceLocation) &&
    assertEqual(vec1.z, vec2.z, accuracy: accuracy, "\(messagePrefix())z", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<V: Vector4Type>(
    _ vec1: V,
    _ vec2: V,
    accuracy: V.Scalar,
    messagePrefix: @escaping @autoclosure () -> String = "",
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where V.Scalar: FloatingPoint {

    assertEqual(vec1.x, vec2.x, accuracy: accuracy, "\(messagePrefix())x", sourceLocation: sourceLocation) &&
    assertEqual(vec1.y, vec2.y, accuracy: accuracy, "\(messagePrefix())y", sourceLocation: sourceLocation) &&
    assertEqual(vec1.z, vec2.z, accuracy: accuracy, "\(messagePrefix())z", sourceLocation: sourceLocation) &&
    assertEqual(vec1.w, vec2.w, accuracy: accuracy, "\(messagePrefix())w", sourceLocation: sourceLocation)
}

// MARK: FloatingPoint array equality

@discardableResult
public func assertEqual<T>(
    _ values1: [T],
    _ values2: [T],
    accuracy: T,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    var success = true

    zip(values1, values2).enumerated().forEach { tuple in
        let index = tuple.offset
        let (v1, v2) = tuple.element

        success = assertEqual(v1, v2, accuracy: accuracy, "\(index)", sourceLocation: sourceLocation) && success
    }

    return success
}

// MARK: FloatingPoint tuple equality

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T),
    _ values2: (T, T),
    accuracy: T,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T),
    _ values2: (T, T),
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T, T),
    _ values2: (T, T, T),
    accuracy: T,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.2, values2.2, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T, T),
    _ values2: (T, T, T),
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.2, values2.2, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T, T, T),
    _ values2: (T, T, T, T),
    accuracy: T,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.2, values2.2, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.3, values2.3, accuracy: accuracy, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

@discardableResult
public func assertEqual<T>(
    _ values1: (T, T, T, T),
    _ values2: (T, T, T, T),
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(values1.0, values2.0, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.1, values2.1, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.2, values2.2, "\(values1) != \(values2)", sourceLocation: sourceLocation) &&
    assertEqual(values1.3, values2.3, "\(values1) != \(values2)", sourceLocation: sourceLocation)
}

// MARK: SIMD3 equality

#if ENABLE_SIMD && canImport(simd)

@discardableResult
public func assertEqual<T>(
    _ simd1: SIMD3<T>,
    _ simd2: SIMD3<T>,
    accuracy: T,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool where T: FloatingPoint {

    assertEqual(simd1.x, simd2.x, accuracy: accuracy, "x", sourceLocation: sourceLocation) &&
    assertEqual(simd1.y, simd2.y, accuracy: accuracy, "y", sourceLocation: sourceLocation) &&
    assertEqual(simd1.z, simd2.z, accuracy: accuracy, "z", sourceLocation: sourceLocation)
}

#endif // #if ENABLE_SIMD && canImport(simd)

// MARK: ClosedShape2Intersection equality

@discardableResult
public func assertEqual<T: Vector2FloatingPoint>(
    _ actual: ClosedShape2Intersection<T>,
    _ expected: ClosedShape2Intersection<T>,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool {

    guard actual != expected else {
        return true
    }

    Issue.record("\(actual) is not equal to \(expected)", sourceLocation: sourceLocation)

    let printPoint: (T) -> String = { point in
        ".init(x: \(point.x), y: \(point.y))"
    }
    let printPointNormal: (PointNormal<T>) -> String = { pn in
        """
            .init(
                point: \(printPoint(pn.point)),
                normal: \(printPoint(pn.normal))
            )
        """
    }
    let printPair: (ClosedShape2Intersection<T>.Pair) -> String = { pair in
        """
            .init(
                enter: \(printPointNormal(pair.enter)),
                exit: \(printPointNormal(pair.exit)),
            )
        """
    }

    var buffer = ""

    switch actual {
    case .contained:
        buffer = ".contained"

    case .contains:
        buffer = ".contains"

    case .noIntersection:
        buffer = ".noIntersection"

    case .singlePoint(let pn):
        buffer = """
        .singlePoint(
        \(printPointNormal(pn))
        )
        """

    case .pairs(let points):
        buffer = """
        .pairs(
        \(points.map(printPair).joined(separator: ",\n"))
        )
        """
    }

    print(buffer)

    return false
}

// MARK: ConvexLineIntersection equality

@discardableResult
public func assertEqual<T: Vector2FloatingPoint>(
    _ actual: ConvexLineIntersection<T>,
    _ expected: ConvexLineIntersection<T>,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool {

    _assertEqual(actual, expected, sourceLocation: sourceLocation) { point -> String in
        ".init(x: \(point.x), y: \(point.y))"
    }
}

@discardableResult
public func assertEqual<T: Vector3FloatingPoint>(
    _ actual: ConvexLineIntersection<T>,
    _ expected: ConvexLineIntersection<T>,
    sourceLocation: SourceLocation = #_sourceLocation
) -> Bool {

    return _assertEqual(actual, expected, sourceLocation: sourceLocation) { point -> String in
        ".init(x: \(point.x), y: \(point.y), z: \(point.z))"
    }
}

@discardableResult
func _assertEqual<T: VectorFloatingPoint>(
    _ act: ConvexLineIntersection<T>,
    _ exp: ConvexLineIntersection<T>,
    sourceLocation: SourceLocation = #_sourceLocation,
    printPoint: @escaping (T) -> String
) -> Bool {

    guard act != exp else {
        return true
    }

    Issue.record("\(act) is not equal to \(exp)", sourceLocation: sourceLocation)

    let printPointNormal: (LineIntersectionPointNormal<T>) -> String = { pn in
        """
            .init(
                normalizedMagnitude: \(pn.normalizedMagnitude),
                point: \(printPoint(pn.point)),
                normal: \(printPoint(pn.normal))
            )
        """
    }

    var buffer = ""

    switch act {
    case .contained:
        buffer = ".contained"
    case .noIntersection:
        buffer = ".noIntersection"
    case .enter(let pn):
        buffer = """
        .enter(
        \(printPointNormal(pn))
        )
        """
    case .exit(let pn):
        buffer = """
        .exit(
        \(printPointNormal(pn))
        )
        """
    case .singlePoint(let pn):
        buffer = """
        .singlePoint(
        \(printPointNormal(pn))
        )
        """
    case let .enterExit(enter, exit):
        buffer = """
        .enterExit(
        \(printPointNormal(enter)),
        \(printPointNormal(exit))
        )
        """
    }

    print(buffer)

    return false
}

func printAssertMatrix<Matrix: MatrixType>(_ matrix: Matrix) where Matrix.Scalar: CustomStringConvertible {
    func value(_ col: Int, _ row: Int) -> String {
        matrix[col, row].description
    }

    let matrix = matrix
    var hasNegCol: [Bool] = []
    var lenCol: [Int] = []

    for col in 0..<matrix.columnCount {
        var hasNegative = false
        var maxLength = 0
        for row in 0..<matrix.rowCount {
            hasNegative = hasNegative || matrix[col, row] < 0
        }

        hasNegCol.append(hasNegative)

        for row in 0..<matrix.rowCount {
            var length = value(col, row).count
            if hasNegative && matrix[col, row] >= 0 {
                length += 1
            }

            maxLength = max(maxLength, length)
        }

        lenCol.append(maxLength)
    }

    for row in 0..<matrix.rowCount {
        var args: [String] = []
        for col in 0..<matrix.columnCount {
            args.append(
                padded(value(col, row), hasNegCol[col], count: lenCol[col])
            )
        }

        print("        assertEqual(sut.r\(row), (\(args.joined(separator: ", "))))")
    }
}

func padded(_ str: String, _ hasNeg: Bool, count: Int) -> String {
    var pre = ""
    var suf = String(repeating: " ", count: count - str.count)

    if hasNeg && !str.hasPrefix("-") && !suf.isEmpty {
        pre = String(suf.removeLast())
    }

    return "\(pre)\(str)\(suf)"
}
