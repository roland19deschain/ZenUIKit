#if os(iOS)
import UIKit

public extension UIImage {
	
	/// Returns an image made of the specified region of the receiver.
	///
	/// - Parameter rect: The region of the image to keep, in pixels of the underlying `CGImage`.
	/// - Returns: The cropped image, or the receiver if `rect` is outside the image.
	func cropped(to rect: CGRect) -> UIImage {
		guard
			let cgImage,
			let image = cgImage.cropping(to: rect)
		else {
			return self
		}
		return UIImage(
			cgImage: image,
			scale: scale,
			orientation: imageOrientation
		)
	}
	
}
#endif
