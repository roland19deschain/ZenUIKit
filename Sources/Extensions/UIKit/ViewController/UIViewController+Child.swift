#if os(iOS)
import UIKit

public extension UIViewController {
	
	/// Adds the specified view controller as a child of the receiver
	/// and pins its view to the edges of the target view.
	///
	/// - Parameters:
	///   - viewController: The view controller to be added as a child.
	///   - targetView: The view on which `viewController.view` will be placed (if `nil`, the receiver’s `view` is used).
	func addChild(
		viewController: UIViewController,
		targetView: UIView? = nil
	) {
		guard let targetView = targetView ?? view else {
			assertionFailure("view is missing")
			return
		}
		addChild(viewController)
		viewController.didMove(toParent: self)
		viewController.view.frame = targetView.bounds
		
		viewController
			.view
			.translatesAutoresizingMaskIntoConstraints = false
		
		targetView.addSubview(viewController.view) {
			viewController.view.boundsConstraints(to: targetView)
		}
	}
	
	/// Adds the specified view controller as a child of the receiver
	/// and pins its view to the edges of the target view with a fade-in animation.
	///
	/// - Parameters:
	///   - viewController: The view controller to be added as a child.
	///   - targetView: The view on which `viewController.view` will be placed (if `nil`, the receiver’s `view` is used).
	///   - duration: The total duration of the animations, measured in seconds.
	///   - delay: The amount of time (measured in seconds) to wait before beginning the animations.
	///   - completion: A block object to be executed when the animation sequence ends.
	func addChildAnimated(
		viewController: UIViewController,
		targetView: UIView? = nil,
		duration: TimeInterval = 0.3,
		delay: TimeInterval = 0,
		completion: ((Bool) -> Void)? = nil
	) {
		guard let targetView = targetView ?? view else {
			assertionFailure("view is missing")
			return
		}
		
		viewController.view.alpha = 0
		
		addChild(
			viewController: viewController,
			targetView: targetView
		)
		
		UIView.animate(
			withDuration: duration,
			delay: delay,
			options: .curveEaseInOut,
			animations: {
				viewController.view.alpha = 1
			},
			completion: completion
		)
	}
	
	/// Removes the specified child view controller from the receiver
	/// and its view from the view hierarchy.
	///
	/// - Parameter viewController: The child view controller to remove.
	func removeChild(viewController: UIViewController) {
		viewController.willMove(toParent: nil)
		viewController.view.removeFromSuperview()
		viewController.removeFromParent()
	}
	
	/// Removes the specified child view controller from the receiver
	/// and its view from the view hierarchy after a fade-out animation.
	///
	/// - Parameters:
	///   - viewController: The child view controller to remove.
	///   - duration: The total duration of the animations, measured in seconds.
	///   - delay: The amount of time (measured in seconds) to wait before beginning the animations.
	///   - completion: A block object to be executed when the animation sequence ends.
	func removeChildAnimated(
		viewController: UIViewController,
		duration: TimeInterval = 0.3,
		delay: TimeInterval = 0,
		completion: ((Bool) -> Void)? = nil
	) {
		UIView.animate(
			withDuration: duration,
			delay: delay,
			options: .curveEaseInOut
		) {
			viewController.view.alpha = 0
		} completion: { success in
			self.removeChild(viewController: viewController)
			completion?(success)
		}
	}
	
}
#endif
