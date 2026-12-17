import UIKit

/// A visual effect view with an adjustable effect intensity.
///
/// ```swift
/// let blurView = VisualEffectView()
/// blurView.populate(visualEffect: UIBlurEffect(style: .regular))
/// blurView.populate(intensity: 0.3)
/// ```
open class VisualEffectView: UIVisualEffectView {
	
	// MARK: - Stored Properties
	
	private let animator = UIViewPropertyAnimator()
	
	// MARK: - Life Cycle
	
	/// Creates a visual effect view without an effect.
	public init() {
		super.init(effect: nil)
		setup()
	}
	
	public required init?(coder aDecoder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	isolated deinit {
		animator.stopAnimation(true)
	}
	
}

// MARK: - Setup

private extension VisualEffectView {
	
	func setup() {
		animator.pausesOnCompletion = true
	}
	
}

// MARK: - Controls

public extension VisualEffectView {
	
	/// Sets the visual effect, which is applied with the current intensity.
	///
	/// - Parameter visualEffect: The visual effect to apply.
	func populate(visualEffect: UIVisualEffect) {
		animator.stopAnimation(true)
		animator.addAnimations { [weak self] in
			guard let self else {
				return
			}
			effect = visualEffect
		}
	}
	
	/// Sets the intensity of the visual effect.
	///
	/// - Parameter intensity: The intensity, from `0.0` (no effect) to `1.0` (full effect).
	func populate(intensity: CGFloat) {
		animator.fractionComplete = intensity
	}
	
}
