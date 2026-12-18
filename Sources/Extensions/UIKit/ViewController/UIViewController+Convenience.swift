#if os(iOS)
import UIKit

public extension UIViewController {
	
	/// Returns the top-most visible view controller in the receiver's hierarchy.
	///
	/// Goes through navigation controllers, tab bar controllers and presented view controllers.
	var currentlyVisibleViewController: UIViewController? {
		switch self {
		case let navigationController as UINavigationController:
			return navigationController.visibleViewController?.currentlyVisibleViewController
		case let tabBarController as UITabBarController:
			return tabBarController.selectedViewController?.currentlyVisibleViewController
		default:
			return presentedViewController?.currentlyVisibleViewController ?? self
		}
	}
	
}
#endif
