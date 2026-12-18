#if os(iOS)
import UIKit

/// A visual effect view with an adjustable effect intensity.
///
/// ```swift
/// let blurView = VisualEffectView()
/// blurView.populate(visualEffect: UIBlurEffect(style: .regular))
/// blurView.populate(intensity: 0.3)
/// ```
///
/// The intensity is implemented with a paused property animator, which retains the view
/// while it is active. So the animator is active only while the view is in a window.
open class VisualEffectView: UIVisualEffectView {
	
	// MARK: - Stored Properties
	
	private let animator = UIViewPropertyAnimator()
	private var visualEffect: UIVisualEffect?
	private var intensity: CGFloat?
	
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
	
	// MARK: - Window
	
	open override func didMoveToWindow() {
		super.didMoveToWindow()
		
		updateAnimator()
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
		self.visualEffect = visualEffect
		updateAnimator()
	}
	
	/// Sets the intensity of the visual effect.
	///
	/// - Parameter intensity: The intensity, from `0.0` (no effect) to `1.0` (full effect).
	func populate(intensity: CGFloat) {
		self.intensity = intensity
		
		guard window != nil, visualEffect != nil else {
			return
		}
		animator.fractionComplete = intensity
	}
	
}

// MARK: - Animator

private extension VisualEffectView {
	
	/// Restarts the animator with the current effect and intensity while the view is in a window,
	/// and stops it otherwise, so that the active animator does not keep the view alive.
	func updateAnimator() {
		animator.stopAnimation(true)
		effect = nil
		
		guard window != nil, let visualEffect else {
			return
		}
		animator.addAnimations { [weak self] in
			self?.effect = visualEffect
		}
		if let intensity {
			animator.fractionComplete = intensity
		}
	}
	
}
#endif
