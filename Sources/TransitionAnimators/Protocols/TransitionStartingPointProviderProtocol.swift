#if os(iOS)
import UIKit

/// A type that provides the point a view controller grows from
/// during `ScaleTransformPresentTransitionAnimator` transition.
@MainActor public protocol TransitionStartingPointProviderProtocol {
	
	/// Returns the point, in the container view coordinates, the view controller grows from.
	///
	/// - Parameter viewController: The view controller being presented.
	/// - Returns: The starting point of the transition.
	func transitionStartingPoint(
		for viewController: UIViewController
	) -> CGPoint
	
}
#endif
