#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Returns a path that outlines the stroke area of the receiver,
	/// using its line width, cap, join and miter limit.
	///
	/// Returns an empty path if the stroke area cannot be created.
	var strokeArea: UIBezierPath {
		guard let path = CGPath(
			__byStroking: cgPath,
			transform: nil,
			lineWidth: lineWidth,
			lineCap: lineCapStyle,
			lineJoin: lineJoinStyle,
			miterLimit: miterLimit
		) else {
			return UIBezierPath()
		}
		return UIBezierPath(cgPath: path)
	}
	
}
#endif
