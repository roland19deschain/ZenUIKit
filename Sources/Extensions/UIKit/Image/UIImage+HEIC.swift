#if os(iOS)
import UIKit

public extension UIImage {
	
	/// Returns `true` if the device supports encoding HEIC images.
	var isHeicSupported: Bool {
		(CGImageDestinationCopyTypeIdentifiers() as! [String]).contains("public.heic")
	}
	
	/// Returns the image encoded in the HEIC format with the maximum quality,
	/// or `nil` if encoding fails.
	var heicData: Data? {
		heicData()
	}
	
	/// Returns the image encoded in the HEIC format.
	///
	/// - Parameter compressionQuality: The quality of the resulting image,
	///   from `0.0` (maximum compression) to `1.0` (maximum quality).
	/// - Returns: The HEIC data, or `nil` if encoding fails.
	func heicData(compressionQuality: CGFloat = 1) -> Data? {
		guard
			let mutableData = CFDataCreateMutable(nil, 0),
			let destination = CGImageDestinationCreateWithData(
				mutableData,
				"public.heic" as CFString,
				1,
				nil
			),
			let cgImage
		else {
			return nil
		}
		CGImageDestinationAddImage(
			destination,
			cgImage,
			[
//				kCGImageDestinationImageMaxPixelSize : maxPixelSize,
				kCGImageDestinationLossyCompressionQuality: compressionQuality,
				kCGImagePropertyOrientation: cgImageOrientation.rawValue
			] as [CFString : Any] as CFDictionary
		)
		guard CGImageDestinationFinalize(destination) else {
			return nil
		}
		return mutableData as Data
	}
	
}
#endif
