#if os(iOS)
import UIKit

public extension UISwitch {
	
	/// The color used to tint the appearance of the switch when it’s in the off position.
	///
	/// - Warning: Relies on the private view hierarchy of `UISwitch`
	///   and may stop working in future iOS versions.
	var offTintColor: UIColor {
		set {
			subviews.first?.subviews.first?.backgroundColor = newValue
		}
		get {
			subviews.first?.subviews.first?.backgroundColor ?? .clear
		}
	}
	
}
#endif
