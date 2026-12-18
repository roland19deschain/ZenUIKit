#if os(iOS)
import UIKit

/// A marker protocol that adds methods for adding subviews together with their constraints.
///
/// `UIView` already conforms to it.
@MainActor public protocol SuperviewProtocol {}

extension UIView: SuperviewProtocol {}

public extension SuperviewProtocol where Self: UIView {

	/// Adds a subview and activates the constraints built by the given closure.
	///
	/// ```swift
	/// view.addSubview(titleLabel) {
	///     titleLabel.centerConstraints(to: view)
	/// }
	/// ```
	///
	/// - Parameters:
	///   - view: The view to add as a subview.
	///   - constraints: A closure that builds the constraints to activate.
	func addSubview<View: UIView>(
		_ view: View,
		@AutoLayoutBuilder constraints: () -> [NSLayoutConstraint]
	) {
		addSubview(view)
		NSLayoutConstraint.activate(constraints())
	}

	/// Adds subviews and activates the constraints built by the given closure.
	///
	/// - Parameters:
	///   - views: The views to add as subviews.
	///   - constraints: A closure that builds the constraints to activate.
	func addSubviews<View: UIView>(
		_ views: [View],
		@AutoLayoutBuilder constraints: () -> [NSLayoutConstraint]
	) {
		views.forEach {
			addSubview($0)
		}
		NSLayoutConstraint.activate(constraints())
	}

}
#endif
