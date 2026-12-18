#if os(iOS)
import UIKit

/// A base class for transition animators that use a spring (bounce) animation.
public class BounceTransitionAnimator: TransitionAnimator {
	
	// MARK: - Stored Properties - Scalars
	
	/// The damping ratio of the spring animation, from `0.0` to `1.0`.
	public let dampingRatio: CGFloat
	
	// MARK: - Life Cycle
	
	/// Creates a bounce transition animator.
	///
	/// - Parameters:
	///   - type: The kind of transition the animator is used for.
	///   - duration: The duration of the transition, in seconds.
	///   - dampingRatio: The damping ratio of the spring animation, from `0.0` to `1.0`.
	public init(
		type: TransitionType = .navigation,
		duration: TimeInterval = 0.5,
		dampingRatio: CGFloat = 0.75
	) {
		self.dampingRatio = dampingRatio
		
		super.init(
			type: type,
			duration: duration
		)
	}
	
}
#endif
