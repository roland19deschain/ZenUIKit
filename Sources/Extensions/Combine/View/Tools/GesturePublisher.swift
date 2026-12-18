#if os(iOS)
import UIKit
import Combine

/// A publisher that adds a gesture recognizer to a view
/// and emits it each time the gesture is recognized.
struct GesturePublisher: Publisher {
	
	// MARK: - Stored Properties
	
	private let gestureRecognizer: Output
	
	// MARK: - Life Cycle
	
	@MainActor init(
		view: UIView,
		builder: () -> Output
	) {
		gestureRecognizer = builder()
		view.addGestureRecognizer(gestureRecognizer)
	}
	
	@MainActor init(
		view: UIView,
		gesture: Gesture,
		delegate: UIGestureRecognizerDelegate? = nil
	) {
		gestureRecognizer = GestureRecognizerFactory().gestureRecognizer(
			for: gesture
		)
		gestureRecognizer.delegate = delegate
		view.addGestureRecognizer(gestureRecognizer)
	}
	
	// MARK: - Publisher
	
	typealias Output = UIGestureRecognizer
	typealias Failure = Never
	
	func receive<S>(subscriber: S) where
		S: Subscriber,
		GesturePublisher.Failure == S.Failure,
		GesturePublisher.Output == S.Input {
		// UIKit objects must be configured on the main thread,
		// so the publisher must be subscribed to on the main thread.
		// `assumeIsolated` runs the closure synchronously on the current (main) thread,
		// so the subscriber is never accessed concurrently.
		nonisolated(unsafe) let subscriber = subscriber
		MainActor.assumeIsolated {
			let subscription = GestureSubscription(
				subscriber: subscriber,
				gestureRecognizer: gestureRecognizer
			)
			subscriber.receive(subscription: subscription)
		}
	}
	
}
#endif
