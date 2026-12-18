#if os(iOS)
import UIKit

public extension UIView {
	
	/// Creates a view with the specified background color.
	///
	/// - Parameter color: The background color of the view.
	convenience init(color: UIColor) {
		self.init()
		
		backgroundColor = color
	}
	
}
#endif
