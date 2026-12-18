#if os(iOS)
import UIKit

// MARK: - Life Cycle

public extension NSDirectionalEdgeInsets {
	
	/// Creates directional edge insets with the same value for all edges.
	///
	/// ```swift
	/// NSDirectionalEdgeInsets(uniform: 16) // top: 16, leading: 16, bottom: 16, trailing: 16
	/// ```
	///
	/// - Parameter uniform: The value to use for all edges.
	init(uniform: CGFloat) {
		self.init(
			top: uniform,
			leading: uniform,
			bottom: uniform,
			trailing: uniform
		)
	}
	
	/// Creates directional edge insets with horizontal and vertical values.
	///
	/// ```swift
	/// NSDirectionalEdgeInsets(horizontal: 20, vertical: 10) // top: 10, leading: 20, bottom: 10, trailing: 20
	/// ```
	///
	/// - Parameters:
	///   - horizontal: The value to use for the leading and trailing edges.
	///   - vertical: The value to use for the top and bottom edges.
	init(
		horizontal: CGFloat,
		vertical: CGFloat
	) {
		self.init(
			top: vertical,
			leading: horizontal,
			bottom: vertical,
			trailing: horizontal
		)
	}
	
}

// MARK: - Introspection

public extension NSDirectionalEdgeInsets {
	
	/// Returns the sum of leading and trailing insets.
	var horizontal: CGFloat {
		leading + trailing
	}
	
	/// Returns the sum of top and bottom insets.
	var vertical: CGFloat {
		top + bottom
	}
	
}
#endif
