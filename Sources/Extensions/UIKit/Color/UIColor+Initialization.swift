#if os(iOS)
import UIKit
import ZenSwift

public extension UIColor {
	
	/// Creates a color from a hexadecimal string and the specified opacity.
	///
	/// The string must contain only hexadecimal digits, without a `#` or `0x` prefix.
	/// The initializer fails if the string is not a hexadecimal number.
	///
	/// ```swift
	/// UIColor(hex: "FF8800") // orange
	/// ```
	///
	/// - Parameters:
	///   - string: The string with a hexadecimal `RRGGBB` number.
	///   - alpha: The opacity value of the color, from `0.0` to `1.0`.
	convenience init?(
		hex string: String,
		alpha: CGFloat = 1
	) {
		guard let hex: Int = string.hex else {
			return nil
		}
		self.init(
			hex: hex,
			alpha: alpha
		)
	}
	
	/// Creates a color from a hexadecimal number and the specified opacity.
	///
	/// ```swift
	/// UIColor(hex: 0xFF8800) // orange
	/// ```
	///
	/// - Parameters:
	///   - hex: The hexadecimal `0xRRGGBB` number.
	///   - alpha: The opacity value of the color, from `0.0` to `1.0`.
	convenience init(
		hex: Int,
		alpha: CGFloat = 1
	) {
		self.init(
			red: CGFloat((hex & 0xFF0000) >> 16) / CGFloat(0xFF),
			green: CGFloat((hex & 0x00FF00) >> 8) / CGFloat(0xFF),
			blue: CGFloat((hex & 0x0000FF) >> 0) / CGFloat(0xFF),
			alpha: alpha
		)
	}
	
}
#endif
