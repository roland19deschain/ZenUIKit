#if os(iOS)
import UIKit
import ZenSwift

public extension UIImage {
	
	/// Returns the image rotated by the specified angle.
	///
	/// The size of the result is enlarged to fit the whole rotated image.
	///
	/// - Parameter radians: The rotation angle, in radians.
	/// - Returns: The rotated image.
	func rotated(to radians: CGFloat) -> UIImage {
		let rotationTransform = CGAffineTransform(rotationAngle: radians)
		var newSize = CGRect(
			origin: .zero,
			size: size
		).applying(rotationTransform).size
		
		// Trim off the extremely small float value
		// to prevent core graphics from rounding it up.
		newSize.width = floor(newSize.width)
		newSize.height = floor(newSize.height)
		return UIGraphicsImageRenderer(
			size: newSize,
			opaque: !hasAlphaChannel,
			scale: scale
		).image { context in
			context.cgContext.translateBy(
				x: newSize.width / 2,
				y: newSize.height / 2
			)
			context.cgContext.rotate(by: radians)
			
			let drawRect = CGRect(
				x: -size.width / 2,
				y: -size.height / 2,
				width: size.width,
				height: size.height
			)
			draw(in: drawRect)
		}
	}
	
	/// Returns the image rotated in the direction of the given orientation.
	///
	/// `.left` rotates the image by 90° counterclockwise, `.right` by 90° clockwise,
	/// `.down` by 180°. Other orientations return an unrotated copy.
	/// The width and the height of the result are swapped for `.left` and `.right`.
	///
	/// - Parameter orientation: The orientation that defines the rotation direction.
	/// - Returns: The rotated image.
	func rotated(to orientation: Orientation) -> UIImage {
		let angle: CGFloat
		switch orientation {
		case .left:		angle = -90.radians
		case .right:	angle = 90.radians
		case .down:		angle = 180.radians
		default:		angle = 0
		}
		let isQuarterTurn: Bool = orientation == .left || orientation == .right
		let newSize: CGSize = isQuarterTurn
			? CGSize(width: size.height, height: size.width)
			: size
		return UIGraphicsImageRenderer(
			size: newSize,
			opaque: !hasAlphaChannel,
			scale: scale
		).image { context in
			// Rotate around the center of the canvas.
			context.cgContext.translateBy(
				x: newSize.width / 2,
				y: newSize.height / 2
			)
			context.cgContext.rotate(by: angle)
			draw(
				in: CGRect(
					x: -size.width / 2,
					y: -size.height / 2,
					width: size.width,
					height: size.height
				)
			)
		}
	}
	
}
#endif
