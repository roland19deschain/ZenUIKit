#if os(iOS)
import UIKit

public extension UIBezierPath {
	
	/// Returns a new empty Bézier path object.
	static var empty: UIBezierPath {
		.init()
	}
	
}
#endif
