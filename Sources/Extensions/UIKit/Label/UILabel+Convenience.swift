#if os(iOS)
import UIKit

public extension UILabel {
	
	/// A Boolean value indicating whether the text is wider than the label.
	///
	/// Only a single line of text is taken into account.
	var isTruncated: Bool {
		guard
			let font,
			let size = text?.size(withAttributes: [.font: font])
		else {
			return false
		}
		return size.width > bounds.size.width
	}
	
}
#endif
