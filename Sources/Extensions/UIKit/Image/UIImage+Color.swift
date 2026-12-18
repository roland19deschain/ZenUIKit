#if os(iOS)
import UIKit

public extension UIImage {
	
	/// Returns the color of the pixel at the specified position.
	///
	/// The position is in points of the displayed image: the image scale
	/// and orientation are taken into account. Any pixel format is supported.
	///
	/// - Parameter position: The position of the pixel, in points.
	/// - Returns: The color of the pixel, or `nil` if the position is outside the image.
	func color(at position: CGPoint) -> UIColor? {
		guard CGRect(origin: .zero, size: size).contains(position) else {
			return nil
		}
		// Draw the image into a 1×1 pixel RGBA bitmap,
		// so that the requested pixel lands on the only pixel of the bitmap.
		var pixel: [UInt8] = [0, 0, 0, 0]
		let isDrawn: Bool = pixel.withUnsafeMutableBytes { buffer in
			guard let context = CGContext(
				data: buffer.baseAddress,
				width: 1,
				height: 1,
				bitsPerComponent: 8,
				bytesPerRow: 4,
				space: CGColorSpaceCreateDeviceRGB(),
				bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
			) else {
				return false
			}
			context.interpolationQuality = .none
			// UIKit drawing uses the top-left origin.
			context.translateBy(x: 0, y: 1)
			context.scaleBy(x: scale, y: -scale)
			UIGraphicsPushContext(context)
			draw(
				at: CGPoint(
					x: -floor(position.x * scale) / scale,
					y: -floor(position.y * scale) / scale
				),
				blendMode: .copy,
				alpha: 1
			)
			UIGraphicsPopContext()
			return true
		}
		guard isDrawn else {
			return nil
		}
		let alpha = CGFloat(pixel[3]) / 255
		// Unpremultiply the color components.
		let unpremultiplied: (UInt8) -> CGFloat = { component in
			alpha > 0 ? min(CGFloat(component) / 255 / alpha, 1) : 0
		}
		return UIColor(
			red: unpremultiplied(pixel[0]),
			green: unpremultiplied(pixel[1]),
			blue: unpremultiplied(pixel[2]),
			alpha: alpha
		)
	}
	
	/// Returns the average color of the image, or `nil` if it cannot be calculated.
	var averageColor: UIColor? {
		guard let inputImage = CIImage(image: self) else {
			return nil
		}
		let extentVector = CIVector(
			x: inputImage.extent.origin.x,
			y: inputImage.extent.origin.y,
			z: inputImage.extent.size.width,
			w: inputImage.extent.size.height
		)
		guard
			let filter = CIFilter(
				name: "CIAreaAverage",
				parameters: [
					kCIInputImageKey: inputImage,
					kCIInputExtentKey: extentVector
				]
			),
			let outputImage = filter.outputImage
		else {
			return nil
		}
		var bitmap: [UInt8] = .init(repeating: 0, count: 4)
		let context = CIContext(options: [.workingColorSpace: kCFNull as Any])
		context.render(
			outputImage,
			toBitmap: &bitmap,
			rowBytes: 4,
			bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
			format: .RGBA8,
			colorSpace: nil
		)
		return UIColor(
			red: CGFloat(bitmap[0]) / 255,
			green: CGFloat(bitmap[1]) / 255,
			blue: CGFloat(bitmap[2]) / 255,
			alpha: CGFloat(bitmap[3]) / 255
		)
	}
	
	/// Returns the image with all non-transparent pixels filled with the given color.
	///
	/// - Parameter color: The fill color.
	/// - Returns: The tinted image, or the receiver if it cannot be tinted.
	func tinted(in color: UIColor) -> UIImage {
		let width: CGFloat = size.width * scale
		let height: CGFloat = size.height * scale
		let bounds = CGRect(
			x: 0,
			y: 0,
			width: width,
			height: height
		)
		let alphaInfo = CGImageAlphaInfo.premultipliedLast.rawValue
		
		guard
			let context = CGContext(
				data: nil,
				width: Int(width),
				height: Int(height),
				bitsPerComponent: 8,
				bytesPerRow: 0,
				space: CGColorSpaceCreateDeviceRGB(),
				bitmapInfo: CGBitmapInfo(rawValue: alphaInfo).rawValue
			),
			let cgImage
		else {
			return self
		}
		context.clip(
			to: bounds,
			mask: cgImage
		)
		context.setFillColor(color.cgColor)
		context.fill(bounds)
		
		guard let cgImage = context.makeImage() else {
			return self
		}
		return UIImage(
			cgImage: cgImage,
			scale: scale,
			orientation: imageOrientation
		)
	}
	
	/// Returns a grayscale version of the image, or `nil` if it cannot be created.
	var grayscaleImage: UIImage? {
		let bitmapInfo = CGBitmapInfo(rawValue: CGImageAlphaInfo.none.rawValue)
		let context = CGContext(
			data: nil,
			width: Int(size.width),
			height: Int(size.height),
			bitsPerComponent: 8,
			bytesPerRow: 0,
			space: CGColorSpaceCreateDeviceGray(),
			bitmapInfo: bitmapInfo.rawValue
		)
		guard let cgImage, let context else {
			return nil
		}
		let imageRect: CGRect = CGRect(
			origin: .zero,
			size: size
		)
		context.draw(
			cgImage,
			in: imageRect
		)
		return context.makeImage().map {
			UIImage(cgImage: $0)
		}
	}
	
	/// Returns a monochrome version of the image, tinted with the given color.
	///
	/// - Parameter inputColor: The color to tint the image with.
	/// - Returns: The monochrome image, or `nil` if it cannot be created.
	func monochromeImage(inputColor: UIColor = .gray) -> UIImage? {
		guard
			let currentCIImage = CIImage(image: self),
			let filter = CIFilter(name: "CIColorMonochrome")
		else {
			return nil
		}
		filter.setValue(currentCIImage, forKey: "inputImage")
		filter.setValue(1, forKey: "inputIntensity")
		filter.setValue(CIColor(color: inputColor), forKey: "inputColor")
		guard
			let outputImage = filter.outputImage,
			let cgImage = CIContext().createCGImage(
				outputImage,
				from: outputImage.extent
			)
		else {
			return nil
		}
		return UIImage(cgImage: cgImage)
	}
	
}
#endif
