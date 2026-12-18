#if os(iOS)
import UIKit

public extension UITableView {

	/// Selects all rows in the table view.
	///
	/// - Parameter animated: Specify `true` to animate the selection, `false` to make the change immediately.
	func selectAllRows(animated: Bool = false) {
		for section in 0..<numberOfSections {
			for row in 0..<numberOfRows(inSection: section) {
				selectRow(
					at: IndexPath(row: row, section: section),
					animated: animated,
					scrollPosition: .none
				)
			}
		}
	}
	
	/// Deselects all rows in the table view.
	///
	/// - Parameter animated: Specify `true` to animate the deselection, `false` to make the change immediately.
	func deselectAllRows(animated: Bool = false) {
		for section in 0..<numberOfSections {
			for row in 0..<numberOfRows(inSection: section) {
				deselectRow(
					at: IndexPath(row: row, section: section),
					animated: animated
				)
			}
		}
	}
	
}
#endif
