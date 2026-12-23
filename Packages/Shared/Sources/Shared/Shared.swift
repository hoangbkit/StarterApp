import Foundation

public struct Greeter: Sendable {
    public init() {}

    public func greet(name: String) -> String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return "Hello, World!"
        }
        return "Hello, \(trimmed)!"
    }
}

public enum MathHelpers {
    public static func add(_ a: Int, _ b: Int) -> Int {
        a + b
    }

    public static func clamp(_ value: Int, min lower: Int, max upper: Int) -> Int {
        precondition(lower <= upper, "Lower bound must be <= upper bound")
        return Swift.min(Swift.max(value, lower), upper)
    }
}
