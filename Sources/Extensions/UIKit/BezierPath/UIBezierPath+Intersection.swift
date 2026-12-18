#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Returns a path, which is an intersection of the receiver and the given path.
	///
	/// - Important: Must be called inside a drawing context (e.g. in `draw(_:)`),
	///   the receiver is added as a clipping path of the current context.
	/// - Parameter shape: The path to intersect with the receiver.
	/// - Returns: The intersection path, or an empty path if there is no current graphics context.
	func intersection(
		with shape: UIBezierPath
	) -> UIBezierPath {
		addClip()
		
		UIGraphicsGetCurrentContext()?.addPath(shape.cgPath)
		
		guard let intersectionArea = UIGraphicsGetCurrentContext()?.path else {
			return UIBezierPath()
		}
		return UIBezierPath(cgPath: intersectionArea)
	}
	
}
#endif
