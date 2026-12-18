#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Scales the receiver, keeping its center position.
	///
	/// - Parameters:
	///   - scaleX: The factor by which to scale the x-axis.
	///   - scaleY: The factor by which to scale the y-axis.
	func scale(
		x scaleX: CGFloat,
		y scaleY: CGFloat
	) {
		let oBox = cgPath.boundingBoxOfPath
		
		apply(
			CGAffineTransform(
				scaleX: scaleX,
				y: scaleY
			)
		)
		
		let sBox = cgPath.boundingBoxOfPath
		
		let tx = -(sBox.origin.x - oBox.origin.x) - (sBox.width - oBox.width) / 2
		let ty = -(sBox.origin.y - oBox.origin.y) - (sBox.height - oBox.height) / 2
		
		apply(
			CGAffineTransform(
				translationX: tx,
				y: ty
			)
		)
	}
	
}
#endif
