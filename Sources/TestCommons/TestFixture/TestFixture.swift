import Testing
import Geometria
import MiniP5Printer

/// A test fixture class that allows simultaneous test assertions along with
/// generations of visualizations that can be displayed on a [p5.js] sketch.
///
/// [p5.js]: https://editor.p5js.org/
public class TestFixture {
    internal let p5Printer: P5Printer
    private var didFail: Bool = false

    public init(lineScale: Double, renderScale: Double) {
        p5Printer = P5Printer(lineScale: lineScale, renderScale: renderScale)
        p5Printer.shouldStartDebugMode = true
        p5Printer.drawGrid = true
    }

    public func printVisualization() {
        p5Printer.printAll()
    }

    // MARK: Visualization add

    public func add<T: VisualizableGeometricType2>(_ geometry: T?, style: BaseP5Printer.Style? = nil, sourceLocation: SourceLocation = #_sourceLocation) {
        geometry?.addVisualization2D(to: p5Printer, style: style, sourceLocation: sourceLocation)
    }

    public func add<T: VisualizableGeometricType2>(_ geometries: [T], style: BaseP5Printer.Style? = nil, sourceLocation: SourceLocation = #_sourceLocation) {
        for geometry in geometries {
            geometry.addVisualization2D(to: p5Printer, style: style, sourceLocation: sourceLocation)
        }
    }

    public func add<T: VisualizableGeometricType3>(_ geometry: T?, style: BaseP5Printer.Style? = nil, sourceLocation: SourceLocation = #_sourceLocation) {
        geometry?.addVisualization3D(to: p5Printer, style: style, sourceLocation: sourceLocation)
    }

    public func add<T: VisualizableGeometricType3>(_ geometries: [T], style: BaseP5Printer.Style? = nil, sourceLocation: SourceLocation = #_sourceLocation) {
        for geometry in geometries {
            geometry.addVisualization3D(to: p5Printer, style: style, sourceLocation: sourceLocation)
        }
    }

    // MARK: Wrapped assertions

    public func assertions<T: VisualizableGeometricType2>(
        on visualizable: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> AssertionWrapper2<T> {
        .init(fixture: self, value: visualizable, sourceLocation: sourceLocation)
    }

    public func assertions<T: VisualizableGeometricType3>(
        on visualizable: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> AssertionWrapper3<T> {
        .init(fixture: self, value: visualizable, sourceLocation: sourceLocation)
    }

    public func assertions<T>(
        on value: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> AssertionWrapperBase<T> {
        .init(fixture: self, value: value, sourceLocation: sourceLocation)
    }

    // MARK: General assertions

    public func failure(
        _ message: String,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {
        Issue.record(Comment(stringLiteral: message), sourceLocation: sourceLocation)

        didFail = true
    }

    public func assertEquals<T: Equatable>(
        _ actual: T,
        _ expected: T,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        #expect(actual == expected, sourceLocation: sourceLocation)

        didFail = actual != expected || didFail
    }

    @discardableResult
    public func assertEquals<T: FloatingPoint>(
        _ actual: T,
        _ expected: T,
        accuracy: T,
        _ message: @autoclosure () -> String = "",
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool {

        if (actual - expected).magnitude > accuracy {
            #expect(actual == expected, Comment(stringLiteral: message()), sourceLocation: sourceLocation)
            didFail = true
            return false
        }

        return true
    }

    @discardableResult
    public func assertEquals<T: FloatingPoint>(
        _ actual: Angle<T>,
        _ expected: Angle<T>,
        accuracy: T,
        _ message: @autoclosure () -> String = "",
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool {

        if (actual.radians - expected.radians).magnitude > accuracy {
            #expect(actual == expected, Comment(stringLiteral: message()), sourceLocation: sourceLocation)
            didFail = true
            return false
        }

        return true
    }

    @discardableResult
    public func assertEquals<Vector: VectorFloatingPoint>(
        _ actual: Vector,
        _ expected: Vector,
        accuracy: Vector.Scalar,
        _ message: @autoclosure () -> String = "",
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool {

        if actual.scalarCount != expected.scalarCount {
            failure("\(message()) \(actual) != \(expected)".trimmingCharacters(in: .whitespaces), sourceLocation: sourceLocation)
            return false
        }

        for index in 0..<actual.scalarCount {
            if !assertEquals(actual[index], expected[index], accuracy: accuracy, message(), sourceLocation: sourceLocation) {
                return false
            }
        }

        return true
    }

    public func assertTrue(
        _ actual: Bool,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        #expect(actual, sourceLocation: sourceLocation)
        let failed = actual != true

        didFail = failed || didFail
    }

    public func assertFalse(
        _ actual: Bool,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        #expect(!actual, sourceLocation: sourceLocation)
        let failed = actual != false

        didFail = failed || didFail
    }

    // MARK: General geometric assertions

    public func assertEquals<T: VisualizableGeometricType2 & Equatable>(
        _ actual: T,
        _ expected: T,
        message: @autoclosure () -> String = "",
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        actual.addVisualization2D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if actual != expected {
            expected.addVisualization2D(
                to: p5Printer,
                style: expectedStyle(),
                sourceLocation: sourceLocation
            )
        }

        #expect(actual == expected, Comment(stringLiteral: message()), sourceLocation: sourceLocation)
        didFail = actual != expected || didFail
    }

    public func assertEquals<T: VisualizableGeometricType3 & Equatable>(
        _ actual: T,
        _ expected: T,
        message: @autoclosure () -> String = "",
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        actual.addVisualization3D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if actual != expected {
            expected.addVisualization3D(
                to: p5Printer,
                style: expectedStyle(),
                sourceLocation: sourceLocation
            )
        }

        #expect(actual == expected, Comment(stringLiteral: message()), sourceLocation: sourceLocation)
        didFail = actual != expected || didFail
    }

    public func assertEquals<T: VisualizableGeometricType2 & Equatable>(
        _ actual: T?,
        _ expected: T?,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        if let actual = actual {
            actual.addVisualization2D(
                to: p5Printer,
                style: resultStyle(),
                sourceLocation: sourceLocation
            )

            if actual != expected, let expected = expected {
                expected.addVisualization2D(
                    to: p5Printer,
                    style: expectedStyle(),
                    sourceLocation: sourceLocation
                )
            }
        }

        #expect(actual == expected, sourceLocation: sourceLocation)
        didFail = actual != expected || didFail
    }

    public func assertEquals<T: VisualizableGeometricType3 & Equatable>(
        _ actual: T?,
        _ expected: T?,
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        if let actual = actual {
            actual.addVisualization3D(
                to: p5Printer,
                style: resultStyle(),
                sourceLocation: sourceLocation
            )

            if actual != expected, let expected = expected {
                expected.addVisualization3D(
                    to: p5Printer,
                    style: expectedStyle(),
                    sourceLocation: sourceLocation
                )
            }
        }

        #expect(actual == expected, sourceLocation: sourceLocation)
        didFail = actual != expected || didFail
    }

    public func assertEquals<T: VisualizableGeometricType2 & Equatable>(
        _ actual: [T],
        _ expected: [T],
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        for (i, (act, exp)) in zip(actual, expected).enumerated() {
            assertEquals(act, exp, message: "@ \(i)", sourceLocation: sourceLocation)
        }

        #expect(
            actual.count == expected.count,
            "Expected result to have \(expected.count) elements but found \(actual)",
            sourceLocation: sourceLocation
        )

        didFail = actual.count != expected.count || didFail

        if actual.count != expected.count {
            actual.forEach({
                $0.addVisualization2D(to: p5Printer, style: resultStyle(), sourceLocation: sourceLocation)
            })
            expected.forEach({
                $0.addVisualization2D(to: p5Printer, style: expectedStyle(), sourceLocation: sourceLocation)
            })
        }
    }

    public func assertEquals<T: VisualizableGeometricType3 & Equatable>(
        _ actual: [T],
        _ expected: [T],
        sourceLocation: SourceLocation = #_sourceLocation
    ) {

        for (i, (act, exp)) in zip(actual, expected).enumerated() {
            assertEquals(act, exp, message: "@ \(i)", sourceLocation: sourceLocation)
        }

        #expect(
            actual.count == expected.count,
            "Expected result to have \(expected.count) elements but found \(actual)",
            sourceLocation: sourceLocation
        )

        didFail = actual.count != expected.count || didFail

        if actual.count != expected.count {
            actual.forEach({
                $0.addVisualization3D(to: p5Printer, style: resultStyle(), sourceLocation: sourceLocation)
            })
            expected.forEach({
                $0.addVisualization3D(to: p5Printer, style: expectedStyle(), sourceLocation: sourceLocation)
            })
        }
    }

    // MARK: Vectors

    @discardableResult
    public func assertEquals<T: VisualizableGeometricType2 & Vector2FloatingPoint & Equatable>(
        _ actual: T,
        _ expected: T,
        accuracy: T.Scalar,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool {

        actual.addVisualization2D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if !assertEqual(actual, expected, accuracy: accuracy, sourceLocation: sourceLocation) {
            didFail = true
            expected.addVisualization2D(to: p5Printer, style: expectedStyle(), sourceLocation: sourceLocation)

            return false
        }

        return true
    }

    @discardableResult
    public func assertEquals<T: VisualizableGeometricType3 & Vector3FloatingPoint & Equatable>(
        _ actual: T,
        _ expected: T,
        accuracy: T.Scalar,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool {

        actual.addVisualization3D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if !assertEqual(actual, expected, accuracy: accuracy, sourceLocation: sourceLocation) {
            didFail = true
            expected.addVisualization3D(to: p5Printer, style: expectedStyle(), sourceLocation: sourceLocation)

            return false
        }

        return true
    }

    // MARK: FloatingPoint vectors

    @discardableResult
    public func assertEquals<T: VisualizableGeometricType2 & Vector2Type>(
        _ actual: T,
        _ expected: T,
        accuracy: T.Scalar,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool where T.Scalar: FloatingPoint {

        actual.addVisualization2D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if !assertEqual(actual, expected, accuracy: accuracy, sourceLocation: sourceLocation) {
            didFail = true
            expected.addVisualization2D(
                to: p5Printer,
                style: expectedStyle(),
                sourceLocation: sourceLocation
            )

            return false
        }

        return true
    }

    @discardableResult
    public func assertEquals<T: VisualizableGeometricType3 & Vector3Type>(
        _ actual: T,
        _ expected: T,
        accuracy: T.Scalar,
        sourceLocation: SourceLocation = #_sourceLocation
    ) -> Bool where T.Scalar: FloatingPoint {

        actual.addVisualization3D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if !assertEqual(actual, expected, accuracy: accuracy, sourceLocation: sourceLocation) {
            didFail = true
            expected.addVisualization3D(
                to: p5Printer,
                style: expectedStyle(),
                sourceLocation: sourceLocation
            )

            return false
        }

        return true
    }

    // MARK: Intersections

    public func assertEquals<T: Vector2Type & VisualizableGeometricType2>(
        _ actual: ClosedShape2Intersection<T>,
        _ expected: ClosedShape2Intersection<T>,
        sourceLocation: SourceLocation = #_sourceLocation
    ) where T.Scalar: Numeric & CustomStringConvertible {

        actual.addVisualization2D(
            to: p5Printer,
            style: resultStyle(),
            sourceLocation: sourceLocation
        )

        if !assertEqual(actual, expected, sourceLocation: sourceLocation) {
            didFail = true
            expected.addVisualization2D(
                to: p5Printer,
                style: expectedStyle(),
                sourceLocation: sourceLocation
            )
        }
    }

    /// Style to use for actual test result values.
    public func resultStyle() -> P5Printer.Style {
        .init(strokeColor: .init(red: 0, green: 200, blue: 0), fillColor: nil, strokeWeight: 2)
    }

    /// Style to use for expected test result values.
    public func expectedStyle() -> P5Printer.Style {
        .init(strokeColor: .red, fillColor: nil, strokeWeight: 2)
    }

    @discardableResult
    public static func beginFixture(
        lineScale: Double = 2.0,
        renderScale: Double = 1.0,
        _ closure: (TestFixture) throws -> Void
    ) rethrows -> TestFixture {

        let fixture = TestFixture(lineScale: lineScale, renderScale: renderScale)

        try closure(fixture)

        if fixture.didFail {
            fixture.printVisualization()
        }

        return fixture
    }

    public class AssertionWrapperBase<T>: AssertionWrapperType {
        public let fixture: TestFixture
        public let value: T
        var hasVisualized: Bool = false
        var sourceLocation: SourceLocation

        internal init(fixture: TestFixture, value: T, sourceLocation: SourceLocation) {
            self.fixture = fixture
            self.value = value
            self.sourceLocation = sourceLocation
        }

        public final func visualize() {
            guard !hasVisualized else {
                return
            }
            hasVisualized = true

            addVisualization()
        }

        public func addVisualization() {
        }
    }

    public class AssertionWrapper2<T: VisualizableGeometricType2>: AssertionWrapperBase<T> {
        public override func addVisualization() {
            value.addVisualization2D(to: fixture.p5Printer, style: nil, sourceLocation: sourceLocation)
        }
    }

    public class AssertionWrapper3<T: VisualizableGeometricType3>: AssertionWrapperBase<T> {
        public override func addVisualization() {
            value.addVisualization3D(to: fixture.p5Printer, style: nil, sourceLocation: sourceLocation)
        }
    }
}

public protocol AssertionWrapperType {
    associatedtype Value

    var fixture: TestFixture { get }
    var value: Value { get }

    func visualize()
}

/// Protocol for 2D geometric types that can be visualized in a p5.js sketch.
public protocol VisualizableGeometricType2 {
    func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation)
}

public extension VisualizableGeometricType2 {
    func addVisualization2D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        addVisualization2D(to: printer, style: style, sourceLocation: sourceLocation)
    }

    func addVisualization2D(to printer: P5Printer, sourceLocation: SourceLocation = #_sourceLocation) {
        addVisualization2D(to: printer, style: nil, sourceLocation: sourceLocation)
    }
}

/// Protocol for 3D geometric types that can be visualized in a p5.js sketch.
public protocol VisualizableGeometricType3 {
    func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation)
}

public extension VisualizableGeometricType3 {
    func addVisualization3D(to printer: P5Printer, style: P5Printer.Style?, sourceLocation: SourceLocation = #_sourceLocation) {
        addVisualization3D(to: printer, style: style, sourceLocation: sourceLocation)
    }

    func addVisualization3D(to printer: P5Printer, sourceLocation: SourceLocation = #_sourceLocation) {
        addVisualization3D(to: printer, style: nil, sourceLocation: sourceLocation)
    }
}
