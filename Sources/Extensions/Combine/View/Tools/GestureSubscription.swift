#if os(iOS)
import UIKit
import Combine

/// A subscription that forwards recognized gestures to a subscriber.
///
/// Inherits `NSObject`, like `ControlSubscription`, so that it is safe
/// to bridge it to Objective-C as a target.
final class GestureSubscription<SubscriberType: Subscriber>: NSObject, Subscription where
	SubscriberType.Input == UIGestureRecognizer,
	SubscriberType.Failure == Never {
	
	// MARK: - Stored Properties
	
	private var subscriber: SubscriberType?
	private let gestureRecognizer: SubscriberType.Input
	
	// MARK: - Life Cycle
	
	@MainActor init(
		subscriber: SubscriberType,
		gestureRecognizer: SubscriberType.Input
	) {
		self.subscriber = subscriber
		self.gestureRecognizer = gestureRecognizer
		
		super.init()
		
		gestureRecognizer.addTarget(
			self,
			action: #selector(eventHandler)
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
		_ = subscriber?.receive(gestureRecognizer)
	}
	
}
#endif
