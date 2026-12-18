#if os(iOS)
import UIKit
import Combine

/// A subscription that forwards control events to a subscriber.
///
/// Inherits `NSObject`, because UIKit exposes control targets
/// as `AnyHashable` (`UIControl.allTargets`) by bridging them to `NSObject`.
final class ControlSubscription<
	SubscriberType: Subscriber,
	Control: UIControl
>: NSObject, Subscription where
	SubscriberType.Input == Control,
	SubscriberType.Failure == Never {
	
	// MARK: - Stored Properties
	
	private var subscriber: SubscriberType?
	private let control: Control
	
	// MARK: - Life Cycle
	
	@MainActor init(
		subscriber: SubscriberType,
		control: Control,
		event: UIControl.Event
	) {
		self.subscriber = subscriber
		self.control = control
		
		super.init()
		
		control.addTarget(
			self,
			action: #selector(eventHandler),
			for: event
		)
	}
	
	// MARK: - Subscription
	
	func request(_ demand: Subscribers.Demand) {}
	
	// MARK: - Cancellable
	
	func cancel() {
		subscriber = nil
	}
	
	// MARK: - Actions
	
	@objc private func eventHandler() {
		_ = subscriber?.receive(control)
	}
	
}
#endif
