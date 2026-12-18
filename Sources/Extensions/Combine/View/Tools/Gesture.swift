#if os(iOS)
import Foundation

/// A kind of gesture recognizer created by `GestureRecognizerFactory`.
enum Gesture: Sendable {
	case tap
	case swipe
	case longPress
	case pan
	case pinch
	case screenEdgePan
}
#endif
