#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Adds an arrow to the path pointing from the start point to the end point.
	///
	/// - Parameters:
	///   - start: The start point of the arrow.
	///   - end: The end point of the arrow (the arrowhead position).
	///   - lineLength: The length of the arrowhead lines.
	///   - angle: The angle between the arrow shaft and each arrowhead line, in radians.
	func addArrow(
		start: CGPoint,
		end: CGPoint,
		lineLength: CGFloat,
		angle: CGFloat
	) {
		move(to: start)
		addLine(to: end)
		
		let startEndAngle: CGFloat = atan((end.y - start.y) / (end.x - start.x))
			+ ((end.x - start.x) < 0 ? .pi : 0)
		
		let firstLineEnd = CGPoint(
			x: end.x + lineLength * cos(.pi - startEndAngle + angle),
			y: end.y - lineLength * sin(.pi - startEndAngle + angle)
		)
		let secondLineEnd = CGPoint(
			x: end.x + lineLength * cos(.pi - startEndAngle - angle),
			y: end.y - lineLength * sin(.pi - startEndAngle - angle)
		)
		
		addLine(to: firstLineEnd)
		move(to: end)
		addLine(to: secondLineEnd)
	}
	
}
#endif
