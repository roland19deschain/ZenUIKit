#if os(iOS)
import UIKit

public extension UINavigationController {
	
	/// Pushes a view controller onto the receiver’s stack and calls the completion
	/// handler when the transition ends.
	///
	/// - Parameters:
	///   - viewController: The view controller to push onto the stack.
	///     It cannot be a tab bar controller or a view controller that is already on the stack.
	///   - animated: Specify `true` to animate the transition.
	///   - completion: The closure to be executed at the end of the transition.
	func push(
		viewController: UIViewController,
		animated: Bool,
		completion: @escaping () -> Void
	) {
		pushViewController(
			viewController,
			animated: animated
		)
		guard animated, let coordinator = transitionCoordinator else {
			DispatchQueue.main.async {
				completion()
			}
			return
		}
		coordinator.animate(alongsideTransition: nil) { _ in
			completion()
		}
	}
	
	/// Pops the top view controller from the navigation stack and calls the completion
	/// handler when the transition ends.
	///
	/// - Parameters:
	///   - animated: Specify `true` to animate the transition.
	///   - completion: The closure to be executed at the end of the animation.
	/// - Returns: The view controller that was popped from the stack.
	@discardableResult func popViewController(
		animated: Bool,
		completion: @escaping () -> Void
	) -> UIViewController? {
		CATransaction.begin()
		CATransaction.setCompletionBlock(completion)
		let viewController = popViewController(animated: animated)
		CATransaction.commit()
		return viewController
	}
	
	/// Replaces the view controllers managed by the navigation controller with the specified ones
	/// and calls the completion handler when the transition ends.
	///
	/// - Parameters:
	///   - viewControllers: The view controllers to place in the stack, from bottom to top.
	///     The last view controller becomes the top item of the navigation stack.
	///   - animated: Specify `true` to animate the pushing or popping of the top view controller.
	///   - completion: The closure to be executed at the end of the transition.
	func set(
		viewControllers: [UIViewController],
		animated: Bool,
		completion: (() -> Void)?
	) {
		CATransaction.begin()
		CATransaction.setCompletionBlock(completion)
		setViewControllers(
			viewControllers,
			animated: animated
		)
		CATransaction.commit()
	}
	
}
#endif
