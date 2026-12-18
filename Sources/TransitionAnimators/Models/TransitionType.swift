#if os(iOS)
import Foundation

/// The kind of a view controller transition.
public enum TransitionType: Sendable {
	/// A push or pop transition of a navigation controller.
	case navigation
	/// A modal presentation or dismissal.
	case modal
}
#endif
