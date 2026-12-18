#if os(iOS)
import UIKit

@MainActor public extension Array where Element: NSLayoutConstraint {
	
	/// Activates each constraint in the array.
	func activate() {
		NSLayoutConstraint.activate(self)
	}
	
	/// Deactivates each constraint in the array.
	func deactivate() {
		NSLayoutConstraint.deactivate(self)
	}
	
	/// Sets the given priority to each constraint in the array.
	///
	/// - Parameter priority: The priority to set.
	/// - Returns: The same constraints, to allow chaining calls.
	func priority(_ priority: Float) -> [NSLayoutConstraint] {
		map {
			$0.priority(priority)
		}
	}
	
	/// Sets the given priority to each constraint in the array.
	///
	/// - Parameter priority: The priority to set.
	/// - Returns: The same constraints, to allow chaining calls.
	func priority(_ priority: UILayoutPriority) -> [NSLayoutConstraint] {
		map {
			$0.priority(priority)
		}
	}
	
}
#endif
