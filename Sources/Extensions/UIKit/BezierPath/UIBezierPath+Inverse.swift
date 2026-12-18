#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Options for building an inverse `UIBezierPath`.
	enum InverseOption: Sendable {
		/// The path is inverted within an infinite rectangle.
		case infiniteSurroundings
		/// The path is inverted within its bounding box, including the control points.
		case boundingBoxWithControlPoints
		/// The path is inverted within its smallest bounding box, excluding the control points.
		case smallestBoundingBox
	}
	
	/// Returns the receiver turned inside out, in accordance with the specified option.
	///
	/// - Parameter option: An option that defines the area the path is inverted within.
	/// - Returns: An inverse path.
	func inverse(with option: InverseOption) -> UIBezierPath {
		var rect: CGRect = .zero
		
		switch option {
		case .infiniteSurroundings:			rect = .infinite
		case .boundingBoxWithControlPoints:	rect = cgPath.boundingBox
		case .smallestBoundingBox:			rect = cgPath.boundingBoxOfPath
		}
		
		let path = UIBezierPath(rect: rect)
		path.append(self)
		path.usesEvenOddFillRule = true
		
		return path
	}
	
}
#endif
