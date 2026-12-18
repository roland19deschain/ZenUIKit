#if os(iOS)
import UIKit

public extension CGRect {

	/// Returns a string formatted to contain the data from the rectangle.
	///
	/// ```swift
	/// CGRect(x: 0, y: 0, width: 10, height: 20).stringRepresentation // "{{0, 0}, {10, 20}}"
	/// ```
	var stringRepresentation: String {
		NSCoder.string(for: self)
	}
	
}
#endif
