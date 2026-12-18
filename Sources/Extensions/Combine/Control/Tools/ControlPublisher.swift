#if os(iOS)
import UIKit
import Combine

/// A publisher that emits a control each time the specified control events occur.
struct ControlPublisher<Control: UIControl>: Publisher {
	
	// MARK: - Stored Properties
	
	private let control: Control
	private let controlEvents: UIControl.Event
	
	// MARK: - Life Cycle
	
	init(
		control: Control,
		events: UIControl.Event
	) {
		self.control = control
		self.controlEvents = events
	}
	
	// MARK: - Publisher
	
	typealias Output = Control
	typealias Failure = Never
	
	func receive<S>(subscriber: S) where
		S: Subscriber,
		S.Failure == Self.Failure,
		S.Input == Self.Output {
		// UIKit objects must be configured on the main thread,
		// so the publisher must be subscribed to on the main thread.
		// `assumeIsolated` runs the closure synchronously on the current (main) thread,
		// so the subscriber is never accessed concurrently.
		nonisolated(unsafe) let subscriber = subscriber
		MainActor.assumeIsolated {
			let subscription = ControlSubscription(
				subscriber: subscriber,
				control: control,
				event: controlEvents
			)
			subscriber.receive(subscription: subscription)
		}
	}
	
}
#endif
