#if os(iOS)
import UIKit

/// A view that draws an axial (linear) gradient.
///
/// ```swift
/// let gradientView = AxialGradientView()
/// gradientView.colors = [.systemBlue, .systemPurple]
/// gradientView.locations = [0, 1]
/// gradientView.direction = .right
/// ```
open class AxialGradientView: UIView {

	// MARK: - Nested Types

	/// The direction of a gradient, from the first color to the last one.
	public enum Direction: Sendable {
		/// From the right edge to the left edge.
		case left
		/// From the left edge to the right edge.
		case right
		/// From the bottom edge to the top edge.
		case up
		/// From the top edge to the bottom edge.
		case down
	}

	// MARK: - Computed Properties - Overridden

	open override class var layerClass: AnyClass {
		CAGradientLayer.self
	}

	// MARK: - Computed Properties - Layers

	private var gradientLayer: CAGradientLayer? {
		layer as? CAGradientLayer
	}

	// MARK: - Stored Properties - Values

	/// The start point of the gradient, in the unit coordinate space of the view.
	public var startPoint: CGPoint = .zero {
		didSet {
			gradientLayer?.startPoint = startPoint
		}
	}

	/// The end point of the gradient, in the unit coordinate space of the view.
	public var endPoint: CGPoint = .zero {
		didSet {
			gradientLayer?.endPoint = endPoint
		}
	}

	/// The direction of the gradient. Setting it updates `startPoint` and `endPoint`.
	public var direction: Direction = .up {
		didSet {
			updateDirection()
		}
	}

	/// The colors of the gradient stops.
	public var colors: [UIColor] = [] {
		didSet {
			updateColors()
		}
	}

	/// The locations of the gradient stops, from `0.0` to `1.0`.
	public var locations: [NSNumber] = [0, 0.5, 1] {
		didSet {
			updateLocations()
		}
	}

	// MARK: - Stored Properties - Overridden

	public  override var bounds: CGRect {
		didSet {
			updateFrame()
		}
	}

}

// MARK: - Update Gradient

private extension AxialGradientView {

	func updateDirection() {
		startPoint = startPoint(direction)
		endPoint = endPoint(direction)

		gradientLayer?.startPoint = startPoint
		gradientLayer?.endPoint = endPoint
	}

	func updateColors() {
		gradientLayer?.colors = colors.map {
			$0.cgColor
		}
	}

	func updateLocations() {
		gradientLayer?.locations = locations
	}

	func updateFrame() {
		gradientLayer?.frame = bounds
	}

}

// MARK: - Direction Points

private extension AxialGradientView {

	func startPoint(_ direction: Direction) -> CGPoint {
		switch direction {
		case .left:		return CGPoint(x: 1, y: 0)
		case .right:	return CGPoint(x: 0, y: 0)
		case .up:		return CGPoint(x: 0, y: 1)
		case .down:		return CGPoint(x: 0, y: 0)
		}
	}

	func endPoint(_ direction: Direction) -> CGPoint {
		switch direction {
		case .left:		return CGPoint(x: 0, y: 0)
		case .right:	return CGPoint(x: 1, y: 0)
		case .up:		return CGPoint(x: 0, y: 0)
		case .down:		return CGPoint(x: 0, y: 1)
		}
	}

}
#endif
