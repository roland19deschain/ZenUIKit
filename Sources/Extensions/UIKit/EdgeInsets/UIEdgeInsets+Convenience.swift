#if os(iOS)
import UIKit

// MARK: - Life Cycle

public extension UIEdgeInsets {
	
	/// Creates edge insets with the same value for all edges.
	///
	/// ```swift
	/// UIEdgeInsets(uniform: 16) // top: 16, left: 16, bottom: 16, right: 16
	/// ```
	///
	/// - Parameter uniform: The inset for all edges. A negative value makes an outset.
	init(uniform: CGFloat) {
		self.init(
			top: uniform,
			left: uniform,
			bottom: uniform,
			right: uniform
		)
	}
	
	/// Creates edge insets with horizontal and vertical values.
	///
	/// ```swift
	/// UIEdgeInsets(horizontal: 20, vertical: 10) // top: 10, left: 20, bottom: 10, right: 20
	/// ```
	///
	/// - Parameters:
	///   - horizontal: The inset for the left and right edges. A negative value makes an outset.
	///   - vertical: The inset for the top and bottom edges. A negative value makes an outset.
	init(
		horizontal: CGFloat,
		vertical: CGFloat
	) {
		self.init(
			top: vertical,
			left: horizontal,
			bottom: vertical,
			right: horizontal
		)
	}
	
}

// MARK: - Introspection

public extension UIEdgeInsets {
	
	/// Returns the sum of left and right insets.
	var horizontal: CGFloat {
		left + right
	}
	
	/// Returns the sum of top and bottom insets.
	var vertical: CGFloat {
		top + bottom
	}
	
}
#endif
