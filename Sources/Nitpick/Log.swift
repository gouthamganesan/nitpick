import OSLog

/// Diagnostics, readable live with:
///
///     log stream --predicate 'subsystem == "com.gouthamg.nitpick"' --style compact
///
/// One rule, and it is absolute: **never log captured or corrected text**, at any
/// level, including in an error message. The clipboard can hold a password when the
/// gesture fires. Log lengths, durations, roles and outcomes instead. Every
/// interpolation here is marked `.public` deliberately, so anything that is not safe
/// to make public simply does not get logged.
enum Log {
    private static let subsystem = "com.gouthamg.nitpick"

    static let app = Logger(subsystem: subsystem, category: "app")
    static let hotkey = Logger(subsystem: subsystem, category: "hotkey")
    static let capture = Logger(subsystem: subsystem, category: "capture")
    static let model = Logger(subsystem: subsystem, category: "model")
    static let pipeline = Logger(subsystem: subsystem, category: "pipeline")
}

extension String {
    var isBlank: Bool { trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
}

extension Duration {
    /// Whole milliseconds, for log lines. There are 1e18 attoseconds in a second.
    var milliseconds: Int {
        let (seconds, attoseconds) = components
        return Int(seconds) * 1000 + Int(attoseconds / 1_000_000_000_000_000)
    }
}
