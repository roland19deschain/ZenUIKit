#if os(iOS)
import UIKit

/// A result builder that collects layout constraints and arrays of constraints
/// into a single array, supporting `if` and `if-else` statements.
///
/// ```swift
/// NSLayoutConstraint.activate {
///     titleLabel.centerConstraints(to: view)
///     titleLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 300)
/// }
/// ```
@MainActor @resultBuilder public struct AutoLayoutBuilder {
	
	/// Builds the constraints of the first branch of an `if-else` statement.
	public static func buildEither(
		first component: [LayoutGroupProtocol]
	) -> [NSLayoutConstraint] {
		component.flatMap {
			$0.constraints
		}
	}
	
	/// Builds the constraints of the second branch of an `if-else` statement.
	public static func buildEither(
		second component: [LayoutGroupProtocol]
	) -> [NSLayoutConstraint] {
		component.flatMap {
			$0.constraints
		}
	}
	
	/// Combines the constraint groups of a block into a single array.
	public static func buildBlock(
		_ components: LayoutGroupProtocol...
	) -> [NSLayoutConstraint] {
		components.flatMap {
			$0.constraints
		}
	}
	
	/// Builds the constraints of an `if` statement without an `else` branch.
	public static func buildOptional(
		_ component: [LayoutGroupProtocol]?
	) -> [NSLayoutConstraint] {
		component?.flatMap {
			$0.constraints
		} ?? []
	}
	
}
#endif
