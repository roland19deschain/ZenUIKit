#if os(iOS)
import UIKit

public extension UIStackView {
	
	/// Adds the views to the end of the `arrangedSubviews` array.
	///
	/// - Parameter views: The views to add.
	func addArrangedSubviews(_ views: [UIView]) {
		views.forEach { addArrangedSubview($0) }
	}
	
	/// Adds the views to the end of the `arrangedSubviews` array.
	///
	/// - Parameter views: The views to add.
	func addArrangedSubviews(_ views: UIView...) {
		views.forEach { addArrangedSubview($0) }
	}
	
	/// Removes all arranged subviews from the stack view and its view hierarchy.
	///
	/// - Returns: The removed views.
	@discardableResult func removeAllArrangedSubviews() -> [UIView] {
		let result = arrangedSubviews
		result.forEach {
			removeArrangedSubview($0)
			$0.removeFromSuperview()
		}
		return result
	}
	
}
#endif
