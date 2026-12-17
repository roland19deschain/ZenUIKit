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
	/// - Parameter orientation: The orientation that defines the rotation direction.
	/// - Returns: The rotated image of the same size.
	func rotated(to orientation: Orientation) -> UIImage {
		UIGraphicsImageRenderer(
			size: size,
			opaque: !hasAlphaChannel,
			scale: scale
		).image { context in
			switch orientation {
			case .left:		context.cgContext.rotate(by: -90.radians)
			case .right:	context.cgContext.rotate(by: 90.radians)
			case .up:		break
			case .down:		context.cgContext.rotate(by: 90.radians)
			default:		break
			}
			draw(at: .zero)
		}
	}
	
}
