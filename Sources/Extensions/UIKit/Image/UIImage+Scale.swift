#if os(iOS)
import UIKit
import ZenCoreGraphics

public extension UIImage {
	
	/// Returns the image scaled to fit the specified size, preserving the aspect ratio.
	///
	/// - Parameter targetSize: The size to fit the image into.
	/// - Returns: The scaled image. Its size may differ from `targetSize` to preserve the aspect ratio.
	func scaled(to targetSize: CGSize) -> UIImage {
		let scaleFactor = min(
			targetSize.width / size.width,
			targetSize.height / size.height
		)
		let scaledImageSize = CGSize(
			width: size.width * scaleFactor,
			height: size.height * scaleFactor
		)
		return UIGraphicsImageRenderer(
			size: scaledImageSize,
			opaque: !hasAlphaChannel,
			scale: scale
		).image { _ in
			draw(in: CGRect(size: scaledImageSize))
		}
	}
	
	/// Returns the image resized to fit the specified size, preserving the aspect ratio.
	///
	/// - Parameter targetSize: The size to fit the image into.
	/// - Returns: The resized image. Its size may differ from `targetSize` to preserve the aspect ratio.
	func resized(to targetSize: CGSize) -> UIImage {
		let imageSize = size
		let widthRatio = targetSize.width / imageSize.width
		let heightRatio = targetSize.height / imageSize.height
		let newSize: CGSize
		if widthRatio > heightRatio {
			newSize = CGSize(
				width: imageSize.width * heightRatio,
				height: imageSize.height * heightRatio
			)
		} else {
			newSize = CGSize(
				width: imageSize.width * widthRatio,
				height: imageSize.height * widthRatio
			)
		}
		return UIGraphicsImageRenderer(
			size: newSize,
			opaque: !hasAlphaChannel,
			scale: scale
		).image { context in
			draw(in: CGRect(size: newSize))
		}
	}
	
}
#endif
