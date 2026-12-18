#if os(iOS)
import UIKit

public extension UIImage {
	
	/// Returns the image decompressed by redrawing it in a bitmap context,
	/// or the receiver if it cannot be redrawn.
	///
	/// Decompressing in advance (e.g. on a background queue) avoids
	/// decoding the image on the main thread during rendering.
	var decompressed: UIImage {
		guard
			let cgImage,
			let context = CGContext(
				data: nil,
				width: Int(size.width),
				height: Int(size.height),
				bitsPerComponent: 8,
				bytesPerRow: 0,
				space: CGColorSpaceCreateDeviceRGB(),
				bitmapInfo: cgImage.alphaInfo.rawValue
			)
		else {
			return self
		}
		let rect = CGRect(
			origin: .zero,
			size: size
		)
		context.draw(
			cgImage,
			in: rect
		)
		guard let decompressedImage = context.makeImage() else {
			return self
		}
		return UIImage(
			cgImage: decompressedImage,
			scale: scale,
			orientation: imageOrientation
		)
	}
	
}
#endif
