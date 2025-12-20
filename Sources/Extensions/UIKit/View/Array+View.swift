import UIKit

public extension Array where Element: UIView {
	
	/// Equalizes width and height of all views in the array.
	/// First view in array determines the size for all others.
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
