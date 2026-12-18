#if os(iOS)
import UIKit
import Combine

/// A subscription that forwards taps of a bar button item to a subscriber.
///
/// A bar button item has a single target, so all subscriptions of an item
/// are registered in its shared `BarButtonItemTapDispatcher`.
final class BarButtonItemSubscription<
	SubscriberType: Subscriber,
	Item: UIBarButtonItem
>: Subscription where
SubscriberType.Input == Item,
SubscriberType.Failure == Never {
	
	// MARK: - Stored Properties
	
	private var subscriber: SubscriberType?
	private let item: Item
	
	// MARK: - Life Cycle
	
	@MainActor init(
		subscriber: SubscriberType,
		item: Item
	) {
		self.subscriber = subscriber
		self.item = item
		
		BarButtonItemTapDispatcher.dispatcher(for: item).add { [weak self] in
			guard let self else {
				return false
			}
			handleTap()
			return true
		}
	}
	
	// MARK: - Subscription
	
	func request(_ demand: Subscribers.Demand) {}
	
	// MARK: - Cancellable
	
	func cancel() {
		subscriber = nil
	}
	
	// MARK: - Actions
	
	private func handleTap() {
		_ = subscriber?.receive(item)
	}
	
}
#endif
