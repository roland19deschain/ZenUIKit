#if os(iOS)
import UIKit

public extension NSLayoutConstraint {
	
	/// Sets the given priority to the constraint.
	///
	/// ```swift
	/// view.widthAnchor.constraint(equalToConstant: 100).priority(.defaultHigh)
	/// ```
	///
	/// - Parameter priority: The priority to set.
	/// - Returns: The receiver, to allow chaining calls.
	func priority(_ priority: Float) -> NSLayoutConstraint {
		self.priority = .init(priority)
		return self
	}

	/// Sets the given priority to the constraint.
	///
	/// ```swift
	/// view.widthAnchor.constraint(equalToConstant: 100).priority(.defaultHigh)
	/// ```
	///
	/// - Parameter priority: The priority to set.
	/// - Returns: The receiver, to allow chaining calls.
	func priority(_ priority: UILayoutPriority) -> NSLayoutConstraint {
		self.priority = priority
		return self
	}

}

public extension NSLayoutConstraint {

	/// Activates the constraints built by the given closure.
	///
	/// ```swift
	/// NSLayoutConstraint.activate {
	///     label.centerConstraints(to: view)
	///     if isCompact {
	///         label.widthAnchor.constraint(equalToConstant: 200)
	///     }
	/// }
	/// ```
	///
	/// - Parameter constraints: A closure that builds the constraints to activate.
	static func activate(
		@AutoLayoutBuilder constraints: () -> [NSLayoutConstraint]
	) {
		activate(constraints())
	}

}
#endif
