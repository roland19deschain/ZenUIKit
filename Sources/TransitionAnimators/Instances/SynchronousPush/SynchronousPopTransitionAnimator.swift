#if os(iOS)
import UIKit

/// A navigation transition animator that pops a view controller, moving both view controllers to the right at the same time.
public final class SynchronousPopTransitionAnimator: TransitionAnimator {
	
	// MARK: - Life Cycle
	
	/// Creates a synchronous pop animator.
	///
	/// - Parameter duration: The duration of the transition, in seconds.
	public init(duration: TimeInterval = 0.3) {
		super.init(
			type: .navigation,
			duration: duration
		)
	}
	
	// MARK: - UIViewControllerAnimatedTransitioning
	
	public override func animateTransition(
		using transitionContext: UIViewControllerContextTransitioning
	) {
		guard
			let fromViewController = transitionContext.viewController(forKey: .from),
			let toViewController = transitionContext.viewController(forKey: .to)
		else {
			return
		}
		transitionContext.containerView.insertSubview(
			toViewController.view,
			belowSubview: fromViewController.view
		)
		
		toViewController.view.center = CGPoint(
			x: fromViewController.view.center.x - toViewController.view.bounds.width,
			y: fromViewController.view.center.y
		)
		let toCenter: CGPoint = fromViewController.view.center
		let fromCenter: CGPoint = CGPoint(
			x: fromViewController.view.center.x + fromViewController.view.bounds.width,
			y: fromViewController.view.center.y
		)
		
		let animator = UIViewPropertyAnimator(
			duration: duration,
			curve: .easeInOut
		) {
			toViewController.view.center = toCenter
			fromViewController.view.center = fromCenter
		}
		
		animator.addCompletion { position in
			transitionContext.completeTransition(
				!transitionContext.transitionWasCancelled
			)
		}
		
		animator.startAnimation()
	}
	
}
#endif
