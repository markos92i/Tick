//
//  ValidationRule.swift
//  Tick
//

/// A type-safe validation rule that knows how to evaluate itself against a value.
/// Error messages are up to the consumer (e.g. a protocol refinement with a localized `error`).
public protocol ValidationRule: Sendable {
    associatedtype Value: Sendable

    /// Returns `true` if the value satisfies this rule.
    func passes(_ value: Value) -> Bool

    /// Whether this rule represents a "required" constraint (skip-if-empty logic).
    var isRequired: Bool { get }

}
