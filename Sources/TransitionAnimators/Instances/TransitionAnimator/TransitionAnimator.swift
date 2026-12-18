#if os(iOS)
import UIKit

/// A base class for view controller transition animators.
///
/// Subclasses override `animateTransition(using:)`.
/// Return an instance from a navigation controller or transitioning delegate.
@MainActor public class TransitionAnimator: NSObject {
	
	// MARK: - Stored Properties
	
	/// The kind of transition the animator is used for.
	let type: TransitionType
	/// The duration of the transition, in seconds.
	let duration: TimeInterval
	
	// MARK: - Life Cycle
	
	/// Creates a transition animator.
	///
	/// - Parameters:
	///   - type: The kind of transition the animator is used for.
	///   - duration: The duration of the transition, in seconds.
	public init(
		type: TransitionType = .navigation,
		duration: TimeInterval = 0.5
	) {
		self.type = type
		self.duration = duration
		
		super.init()
	}
	
}

// MARK: - UIViewControllerAnimatedTransitioning

extension TransitionAnimator: UIViewControllerAnimatedTransitioning {
	
	/// Returns the duration of the transition, passed to the initializer.
	public func transitionDuration(
		using transitionContext: UIViewControllerContextTransitioning?
	) -> TimeInterval {
		duration
	}
	
	/// Performs the transition animation. The base implementation does nothing.
	public func animateTransition(
		using transitionContext: UIViewControllerContextTransitioning
	) {}
	
}
#endif
