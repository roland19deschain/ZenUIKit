#if os(iOS)
import UIKit

public extension UIView {
	
	/// Returns the name of the class, used as a reuse identifier.
	///
	/// ```swift
	/// ProductCell.reuseIdentifier // "ProductCell"
	/// ```
	static var reuseIdentifier: String {
		String(describing: Self.self)
	}
	
	/// Adds the views to the end of the receiver’s list of subviews.
	///
	/// - Parameter subviews: The views to add.
	func addSubviews(_ subviews: [UIView]) {
		subviews.forEach {
			addSubview($0)
		}
	}
	
	/// Returns the first responder, if one exists (searches recursively throughout the whole view hierarchy).
	var currentFirstResponder: UIResponder? {
		guard !isFirstResponder else {
			return self
		}
		for subview in subviews {
			if let firstResponder = subview.currentFirstResponder {
				return firstResponder
			}
		}
		return nil
	}
	
	/// Returns an image of the complete view hierarchy, as it is visible on the screen.
	var snapshot: UIImage? {
		UIGraphicsImageRenderer(
			size: bounds.size,
			opaque: false,
			scale: traitCollection.displayScale
		).image { _ in
			drawHierarchy(
				in: bounds,
				afterScreenUpdates: true
			)
		}
	}
	
}
#endif
