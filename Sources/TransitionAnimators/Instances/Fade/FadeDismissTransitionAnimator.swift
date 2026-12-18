#if os(iOS)
import UIKit

/// A transition animator that dismisses or pops a view controller by fading it out.
public final class FadeDismissTransitionAnimator: TransitionAnimator {
	
	public override func animateTransition(
		using transitionContext: UIViewControllerContextTransitioning
	) {
		guard let fromViewController = transitionContext.viewController(forKey: .from) else {
			return
		}
		
		if
			type == .navigation,
			let toViewController = transitionContext.viewController(forKey: .to)
		{
			transitionContext.containerView.insertSubview(
				toViewController.view,
				belowSubview: fromViewController.view
			)
		}
		
		let animator = UIViewPropertyAnimator(
			duration: duration,
			curve: .easeInOut
		) {
			fromViewController.view.alpha = 0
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
