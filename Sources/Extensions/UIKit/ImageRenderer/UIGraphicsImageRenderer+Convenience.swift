#if os(iOS)
import UIKit

public extension UIGraphicsImageRenderer {
	
	/// Creates an image renderer with the specified size, opacity and scale.
	///
	/// - Parameters:
	///   - size: The size of the images, in points.
	///   - opaque: A Boolean value indicating whether the images are opaque.
	///   - scale: The display scale of the images.
	convenience init(
		size: CGSize,
		opaque: Bool,
		scale: CGFloat
	) {
		let format = UIGraphicsImageRendererFormat()
		format.scale = scale
		format.opaque = opaque
		self.init(
			size: size,
			format: format
		)
	}
	
	/// Creates an image renderer with the specified bounds, opacity and scale.
	///
	/// - Parameters:
	///   - bounds: The bounds of the images, in points.
	///   - opaque: A Boolean value indicating whether the images are opaque.
	///   - scale: The display scale of the images.
	convenience init(
		bounds: CGRect,
		opaque: Bool,
		scale: CGFloat
	) {
		let format = UIGraphicsImageRendererFormat()
		format.scale = scale
		format.opaque = opaque
		self.init(
			bounds: bounds,
			format: format
		)
	}
	
}
#endif
