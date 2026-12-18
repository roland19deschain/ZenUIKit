#if os(iOS)
import UIKit

/// A type that provides the point a view controller shrinks into
/// during `ScaleTransformDismissTransitionAnimator` transition.
@MainActor public protocol TransitionEndPointProviderProtocol {
	
	/// Returns the point, in the container view coordinates, the view controller shrinks into.
	///
	/// - Parameter viewController: The view controller being dismissed.
	/// - Returns: The end point of the transition.
	func transitionEndPoint(
		for viewController: UIViewController
	) -> CGPoint
	
}
#endif
