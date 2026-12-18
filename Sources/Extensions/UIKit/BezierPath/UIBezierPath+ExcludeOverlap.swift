#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Returns a compound path of the receiver and the given path, excluding their intersection area.
	///
	/// The result uses the even-odd fill rule, so the overlapping area is not filled.
	///
	/// - Parameter shape: The path to combine with the receiver.
	/// - Returns: A compound path without the intersection area.
	func excludeOverlap(
		with shape: UIBezierPath
	) -> UIBezierPath {
		let path = UIBezierPath(cgPath: cgPath)
		
		path.append(shape)
		path.usesEvenOddFillRule = true
		
		return path
	}
	
}
#endif
