#if os(iOS)
import UIKit

public extension UITableView {
	
	/// Animates changes in the row heights without reloading the cells.
	func reloadLayout() {
		beginUpdates()
		endUpdates()
	}
	
}
#endif
