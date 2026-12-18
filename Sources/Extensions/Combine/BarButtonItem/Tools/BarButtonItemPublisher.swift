#if os(iOS)
import UIKit
import Combine

/// A publisher that emits a bar button item each time it is tapped.
struct BarButtonItemPublisher<Item: UIBarButtonItem>: Combine.Publisher {
	
	// MARK: - Stored Properties
	
	let item: Item
	
	// MARK: - Life Cycle
	
	init(item: Item) {
		self.item = item
	}
	
	// MARK: - Publisher
	
	typealias Output = Item
	typealias Failure = Never
	
	func receive<S>(subscriber: S) where
		S: Subscriber,
		Self.Failure == S.Failure,
		Self.Output == S.Input {
		// UIKit objects must be configured on the main thread,
		// so the publisher must be subscribed to on the main thread.
		// `assumeIsolated` runs the closure synchronously on the current (main) thread,
		// so the subscriber is never accessed concurrently.
		nonisolated(unsafe) let subscriber = subscriber
		MainActor.assumeIsolated {
			let subscription = BarButtonItemSubscription(
				subscriber: subscriber,
				item: item
			)
			subscriber.receive(subscription: subscription)
		}
	}
	
}
#endif
