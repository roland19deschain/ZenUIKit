#if os(iOS)
import UIKit

/// A transition animator that presents or pushes a view controller by fading it in.
public final class FadePresentTransitionAnimator: TransitionAnimator {
	
	public override func animateTransition(
		using transitionContext: UIViewControllerContextTransitioning
	) {
		guard let toViewController = transitionContext.viewController(forKey: .to) else {
			return
		}
		transitionContext.containerView.addSubview(
			toViewController.view
		)
		toViewController.view.alpha = 0
		
		let animator = UIViewPropertyAnimator(
			duration: duration,
			curve: .easeInOut
		) {
			toViewController.view.alpha = 1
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
