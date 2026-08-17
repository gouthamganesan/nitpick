import Foundation

struct TimedOut: Error {}

/// Runs `operation`, giving up after `duration`.
///
/// This exists because of a real failure: the spinner could hang indefinitely. A
/// model call with no deadline is an unbounded wait, and since the pipeline refuses
/// to start a second correction while one is running, a single hang did not just
/// spin forever — it bricked the gesture until the app was restarted.
///
/// Both tasks are cancelled on the way out, so nothing is left running after the
/// winner is decided. For a background utility that should sit at idle all day,
/// leaking a task per hung correction is exactly the resource creep to avoid.
func withTimeout<T: Sendable>(
    _ duration: Duration,
    operation: @escaping @Sendable () async throws -> T
) async throws -> T {
    try await withThrowingTaskGroup(of: T.self) { group in
        group.addTask { try await operation() }
        group.addTask {
            try await Task.sleep(for: duration)
            throw TimedOut()
        }

        defer { group.cancelAll() }
        guard let first = try await group.next() else { throw TimedOut() }
        return first
    }
}
