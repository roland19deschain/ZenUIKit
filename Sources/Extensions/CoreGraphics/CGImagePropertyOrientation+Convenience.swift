#if os(iOS)
import UIKit

public extension CGImagePropertyOrientation {
	
	/// Creates a Core Graphics image orientation that matches the given UIKit image orientation.
	///
	/// - Parameter orientation: The UIKit image orientation.
	init(_ orientation: UIImage.Orientation) {
		switch orientation {
		case .up:
			self = .up
		case .upMirrored:
			self = .upMirrored
		case .down:
			self = .down
		case .downMirrored:
			self = .downMirrored
		case .left:
			self = .left
		case .leftMirrored:
			self = .leftMirrored
		case .right:
			self = .right
		case .rightMirrored:
			self = .rightMirrored
		@unknown default:
			fatalError()
		}
	}
	
}
#endif
