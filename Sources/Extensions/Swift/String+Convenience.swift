#if os(iOS)
import UIKit

public extension String {
	
	/// Returns a Core Graphics rectangle corresponding to the data in the string.
	///
	/// Returns `.zero` if the string is not in the `"{{x, y}, {w, h}}"` format.
	///
	/// ```swift
	/// "{{0, 0}, {10, 20}}".cgRectRepresentation // CGRect(x: 0, y: 0, width: 10, height: 20)
	/// ```
	var cgRectRepresentation: CGRect {
		NSCoder.cgRect(for: self)
	}
	
}
#endif
