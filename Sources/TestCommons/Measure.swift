import Testing

/// Auxiliary performance test function, that optionally only executes if the
/// current build mode is release (optimized).
public func measure(
    releaseOnly: Bool,
    function: String = #function,
    _ closure: () throws -> Void
) {
    if releaseOnly == isRelease() {
        measure(function: function, closure)
    }
}

/// Auxiliary performance test function.
public func measure(
    function: String = #function,
    sourceLocation: SourceLocation = #_sourceLocation,
    _ closure: () throws -> Void
) {
    var runs: [Stopwatch.Seconds] = []

    for _ in 0..<10 {
        let sw = Stopwatch.startNew()

        do {
            try closure()
        } catch {
            Issue.record(
                "Unexpected error thrown during performance measure: \(error)",
                sourceLocation: sourceLocation
            )

            return
        }

        runs.append(sw.stop())
    }

    let average = runs.reduce(0, +) / Float(runs.count)
    let averageFormatted = _intervalString(average)

    print("\(function): Measured [Time, seconds] average: \(averageFormatted), values: \(runs)")
}

private func _intervalString(_ interval: Stopwatch.Seconds) -> String {
    if interval < 0.001 {
        return "0.000s"
    }

    return "\(String(format: "%.3f", interval))s"
}
