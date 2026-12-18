#if os(iOS)
import UIKit

public extension UIColor {
	
	/// Returns a `CIColor` created from the receiver.
	var coreImageColor: CIColor {
		CIColor(color: self)
	}
	
	/// Returns a tuple with the unpremultiplied components of the color (red, green, blue) and alpha.
	var components: (
		red: CGFloat,
		green: CGFloat,
		blue: CGFloat,
		alpha: CGFloat
		) {
		let ciColor = coreImageColor
		
		return (
			ciColor.red,
			ciColor.green,
			ciColor.blue,
			ciColor.alpha
		)
	}
	
	/// Returns the RGB components of the color as a hexadecimal `0xRRGGBB` number.
	///
	/// The alpha component is ignored.
	var hex: Int {
		var red: CGFloat = 0
		var green: CGFloat = 0
		var blue: CGFloat = 0
		var alpha: CGFloat = 0
		
		getRed(
			&red,
			green: &green,
			blue: &blue,
			alpha: &alpha
		)
		return Int(red * 255) << 16
			| Int(green * 255) << 8
			| Int(blue * 255) << 0
	}
	
	/// Returns the RGB components of the color as an uppercased hexadecimal `RRGGBB` string.
	///
	/// ```swift
	/// UIColor.red.hexString // "FF0000"
	/// ```
	var hexString: String {
		String(format: "%06x", hex).uppercased()
	}
	
	/// Returns `true` if the color is a UIKit placeholder color (e.g., `UIPlaceholderColor`).
	var isPlaceholder: Bool {
		String(describing: self).contains("Placeholder")
	}
	
	/// Returns `.clear` if the color is a UIKit placeholder color (e.g., `UIPlaceholderColor`), otherwise the receiver.
	var safeColor: UIColor {
		guard isPlaceholder else {
			return self
		}
		return .clear
	}
	
	/// Returns the fallback color if the receiver is a UIKit placeholder color (e.g., `UIPlaceholderColor`),
	/// otherwise the receiver.
	///
	/// - Parameter fallback: The color to return instead of a placeholder color.
	/// - Returns: The receiver or `fallback`.
	func safeColor(fallback: UIColor = .clear) -> UIColor {
		guard isPlaceholder else {
			return self
		}
		return fallback
	}
	
}
#endif
