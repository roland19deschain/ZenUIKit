#if os(iOS)
import UIKit

// MARK: - BezierPath

public extension UIView {
	
	/// Rounds the specified corners with the specified radius, using a layer mask.
	///
	/// The mask is built for the current bounds, so call it again after the bounds change.
	///
	/// - Parameters:
	///   - corners: A bitmask value that identifies the corners to round.
	///   - radius: The radius of each corner oval.
	func round(corners: UIRectCorner, radius: CGFloat) {
		let mask = CAShapeLayer()
		mask.path = UIBezierPath(
			roundedRect: bounds,
			byRoundingCorners: corners,
			cornerRadii: CGSize(width: radius, height: radius)
		).cgPath
		layer.mask = mask
	}
	
}

// MARK: - Convenience

public extension UIView {
	
	/// A corner of a view.
	enum Corner: CaseIterable, Sendable {
		/// The top right corner.
		case topRight
		/// The bottom right corner.
		case bottomRight
		/// The top left corner.
		case topLeft
		/// The bottom left corner.
		case bottomLeft
	}
	
	/// Rounds the specified corners with the specified radius, using `layer.maskedCorners`.
	///
	/// ```swift
	/// cardView.round(corners: [.topLeft, .topRight], radius: 16)
	/// ```
	///
	/// - Parameters:
	///   - corners: The corners to round.
	///   - radius: The radius of each corner oval.
	func round(corners: [Corner], radius: CGFloat) {
		layer.maskedCorners = corners.reduce(
			CACornerMask()
		) { partialResult, corner in
			switch corner {
			case .topRight:
				return partialResult.union(.layerMaxXMinYCorner)
			case .bottomRight:
				return partialResult.union(.layerMaxXMaxYCorner)
			case .topLeft:
				return partialResult.union(.layerMinXMinYCorner)
			case .bottomLeft:
				return partialResult.union(.layerMinXMaxYCorner)
			}
		}
		layer.cornerRadius = radius
	}
	
	/// Rounds the specified corners with the specified radius with an animation.
	///
	/// - Parameters:
	///   - corners: The corners to round.
	///   - radius: The radius of each corner oval.
	///   - duration: The total duration of the animation, measured in seconds.
	///     If you specify a negative value or `0`, the changes are made without animating them.
	///   - completion: A closure to be executed when the animation ends.
	func round(
		corners: [Corner],
		radius: CGFloat,
		duration: TimeInterval,
		completion: (() -> Void)? = nil
	) {
		UIView.animate(
			withDuration: duration,
			delay: 0,
			options: .curveEaseInOut
		) {
			self.round(corners: corners, radius: radius)
		} completion: { _ in
			completion?()
		}
	}
	
}
#endif
