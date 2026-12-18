#if os(iOS)
import UIKit

public extension UILayoutPriority {

	/// A priority which is almost required (`999`), so it can still be broken.
	static var almostRequired: UILayoutPriority {
		UILayoutPriority(rawValue: 999)
	}

	/// A priority which is not required at all (`0`).
	static var notRequired: UILayoutPriority {
		UILayoutPriority(rawValue: 0)
	}

}
#endif
