#if os(iOS)
import UIKit
import Combine

// MARK: - CombineCompatible

extension UIView: CombineCompatible {}

// MARK: - Tap

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a tap gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var tapGesturePublisher: AnyPublisher<UITapGestureRecognizer, Never> {
		publisher(gesture: .tap)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func tapGesture(
		builder: () -> UITapGestureRecognizer
	) -> AnyPublisher<UITapGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a tap gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func tapGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UITapGestureRecognizer, Never> {
		publisher(
			gesture: .tap,
			delegate: delegate
		)
	}
	
}

// MARK: - Swipe

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a swipe gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var swipeGesturePublisher: AnyPublisher<UISwipeGestureRecognizer, Never> {
		publisher(gesture: .swipe)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func swipeGesture(
		builder: () -> UISwipeGestureRecognizer
	) -> AnyPublisher<UISwipeGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a swipe gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func swipeGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UISwipeGestureRecognizer, Never> {
		publisher(
			gesture: .swipe,
			delegate: delegate
		)
	}
	
}

// MARK: - Long Press

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a long press gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var longPressGesturePublisher: AnyPublisher<UILongPressGestureRecognizer, Never> {
		publisher(gesture: .longPress)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func longPressGesture(
		builder: () -> UILongPressGestureRecognizer
	) -> AnyPublisher<UILongPressGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a long press gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func longPressGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UILongPressGestureRecognizer, Never> {
		publisher(
			gesture: .longPress,
			delegate: delegate
		)
	}
	
}

// MARK: - Pan

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a pan gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var panGesturePublisher: AnyPublisher<UIPanGestureRecognizer, Never> {
		publisher(gesture: .pan)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func panGesture(
		builder: () -> UIPanGestureRecognizer
	) -> AnyPublisher<UIPanGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a pan gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func panGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UIPanGestureRecognizer, Never> {
		publisher(
			gesture: .pan,
			delegate: delegate
		)
	}
	
}

// MARK: - Pinch

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a pinch gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var pinchGesturePublisher: AnyPublisher<UIPinchGestureRecognizer, Never> {
		publisher(gesture: .pinch)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func pinchGesture(
		builder: () -> UIPinchGestureRecognizer
	) -> AnyPublisher<UIPinchGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a pinch gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func pinchGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UIPinchGestureRecognizer, Never> {
		publisher(
			gesture: .pinch,
			delegate: delegate
		)
	}
	
}

// MARK: - Screen Edge Pan

public extension CombineCompatible where Self: UIView {
	
	/// A publisher that adds a screen edge pan gesture recognizer to the view
	/// and emits it each time the gesture is recognized.
	var screenEdgePanGesturePublisher: AnyPublisher<UIScreenEdgePanGestureRecognizer, Never> {
		publisher(gesture: .screenEdgePan)
	}
	
	/// Returns a publisher that adds the gesture recognizer created by `builder`
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter builder: A closure that creates and configures the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func screenEdgePanGesture(
		builder: () -> UIScreenEdgePanGestureRecognizer
	) -> AnyPublisher<UIScreenEdgePanGestureRecognizer, Never> {
		publisher(builder: builder)
	}
	
	/// Returns a publisher that adds a screen edge pan gesture recognizer with the given delegate
	/// to the view and emits it each time the gesture is recognized.
	///
	/// - Parameter delegate: The delegate of the gesture recognizer.
	/// - Returns: A publisher that emits the gesture recognizer.
	func screenEdgePanGesture(
		delegate: UIGestureRecognizerDelegate
	) -> AnyPublisher<UIScreenEdgePanGestureRecognizer, Never> {
		publisher(
			gesture: .screenEdgePan,
			delegate: delegate
		)
	}
	
}

// MARK: - Publisher for Gesture

private extension CombineCompatible where Self: UIView {
	
	func publisher<T: UIGestureRecognizer>(
		builder: () -> T
	) -> AnyPublisher<T, Never> {
		GesturePublisher(
			view: self,
			builder: builder
		).compactMap {
			$0 as? T
		}.eraseToAnyPublisher()
	}
	
	func publisher<T: UIGestureRecognizer>(
		gesture: Gesture,
		delegate: UIGestureRecognizerDelegate? = nil
	) -> AnyPublisher<T, Never> {
		GesturePublisher(
			view: self,
			gesture: gesture,
			delegate: delegate
		).compactMap {
			$0 as? T
		}.eraseToAnyPublisher()
	}
	
}
#endif
