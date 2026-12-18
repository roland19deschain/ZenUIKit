#if os(iOS)
import UIKit
import ZenCoreGraphics

public extension UIImage {
	
	/// Creates an image filled with the specified color.
	///
	/// The initializer fails if the image cannot be drawn.
	///
	/// - Parameters:
	///   - color: The fill color of the image.
	///   - size: The size of the image, in pixels.
	convenience init?(
		color: UIColor,
		size: CGSize = CGSize(width: 1, height: 1)
	) {
		guard let cgImage = UIGraphicsImageRenderer(
			size: size,
			opaque: false,
			scale: 1
		).image(actions: { _ in
			color.setFill()
			UIRectFill( CGRect(size: size))
		}).cgImage else {
			return nil
		}
		self.init(cgImage: cgImage)
	}
	
}
#endif
