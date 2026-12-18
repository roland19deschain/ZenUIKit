#if os(iOS)
import UIKit

public extension UIImageView {
	
	/// Sets the image with a cross-dissolve animation.
	///
	/// - Parameters:
	///   - newImage: The new image to be displayed in the image view.
	///   - duration: The duration of the transition animation, measured in seconds.
	///   - delay: The amount of time (measured in seconds) to wait before beginning the animations.
	///   - completion: A block object to be executed when the animation sequence ends.
	func animateTransition(
		newImage: UIImage?,
		duration: TimeInterval = 0.2,
		delay: TimeInterval = 0,
		completion: ((Bool) -> Void)? = nil
	) {
		if delay > 0 {
			DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
				UIView.transition(
					with: self,
					duration: duration,
					options: .transitionCrossDissolve,
					animations: { self.image = newImage },
					completion: completion
				)
			}
		} else {
			UIView.transition(
				with: self,
				duration: duration,
				options: .transitionCrossDissolve,
				animations: { self.image = newImage },
				completion: completion
			)
		}
	}
	
}
#endif
