/// Returns `true` if the current build configuration of this module is debug mode.
public func isDebug() -> Bool {
    #if DEBUG

    return true

    #else // DEBUG

    return false

    #endif // DEBUG
}

/// Returns `true` if the current build configuration of this module is release mode.
public func isRelease() -> Bool {
    #if DEBUG

    return false

    #else // DEBUG

    return true

    #endif // DEBUG
}
