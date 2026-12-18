#if os(iOS)
import UIKit

@MainActor public extension Array where Element: UIView {
	
	/// Activates constraints that make all views in the array the same size as the first one.
	///
	/// `translatesAutoresizingMaskIntoConstraints` of all views is set to `false`.
	func equalizeSizes() {
		guard let first else {
			return
		}
		for view in self {
			view.translatesAutoresizingMaskIntoConstraints = false
		}
		for view in dropFirst() {
			NSLayoutConstraint.activate([
				view.widthAnchor.constraint(equalTo: first.widthAnchor),
				view.heightAnchor.constraint(equalTo: first.heightAnchor)
			])
		}
	}
	
}
#endif
