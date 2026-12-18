#if os(iOS)
import UIKit

/// Creates gesture recognizers for the `Gesture` kinds.
@MainActor struct GestureRecognizerFactory {
	
	/// Returns a new gesture recognizer of the given kind.
	func gestureRecognizer(for gesture: Gesture) -> UIGestureRecognizer {
		switch gesture {
		case .tap:
			return UITapGestureRecognizer()
		case .swipe:
			return UISwipeGestureRecognizer()
		case .longPress:
			return UILongPressGestureRecognizer()
		case .pan:
			return UIPanGestureRecognizer()
		case .pinch:
			return UIPinchGestureRecognizer()
		case .screenEdgePan:
			return UIScreenEdgePanGestureRecognizer()
		}
	}
	
}
#endif
