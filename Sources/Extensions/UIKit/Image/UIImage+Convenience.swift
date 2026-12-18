#if os(iOS)
import UIKit

public extension UIImage {
	
	/// Returns the orientation of the image as a Core Graphics image orientation.
	var cgImageOrientation: CGImagePropertyOrientation {
		CGImagePropertyOrientation(imageOrientation)
	}
	
}
#endif
