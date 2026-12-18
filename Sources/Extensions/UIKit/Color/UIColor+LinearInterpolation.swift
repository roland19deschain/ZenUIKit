#if os(iOS)
import UIKit

public extension UIColor {
	
	/// Returns a color linearly interpolated between the receiver and the given color.
	///
	/// ```swift
	/// UIColor.black.linearInterpolation(to: .white, percentage: 0.5) // 50% gray
	/// ```
	///
	/// - Parameters:
	///   - color: The color to interpolate to.
	///   - percentage: The interpolation progress, from `0.0` (the receiver) to `1.0` (`color`).
	/// - Returns: The interpolated color.
	func linearInterpolation(
		to color: UIColor,
		percentage: Double
	) -> UIColor {
		var r0: CGFloat = 0
		var g0: CGFloat = 0
		var b0: CGFloat = 0
		var a0: CGFloat = 0
		getRed(&r0, green: &g0, blue: &b0, alpha: &a0)
		
		var r2: CGFloat = 0
		var g2: CGFloat = 0
		var b2: CGFloat = 0
		var a2: CGFloat = 0
		color.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
		
		return UIColor(
			red: r0 + (r2 - r0) * percentage,
			green: g0 + (g2 - g0) * percentage,
			blue: b0 + (b2 - b0) * percentage,
			alpha: a0 + (a2 - a0) * percentage
		)
	}
	
}
#endif
