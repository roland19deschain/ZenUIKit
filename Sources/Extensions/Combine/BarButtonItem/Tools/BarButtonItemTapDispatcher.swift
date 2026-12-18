#if os(iOS)
import UIKit

/// The target of a bar button item that forwards its taps to all tap subscriptions.
///
/// The dispatcher is retained by the item as an associated object,
/// because `UIBarButtonItem.target` is a weak reference.
@MainActor final class BarButtonItemTapDispatcher: NSObject {
	
	// MARK: - Nested Types
	
	/// A handler of a tap. Returns `false` when its subscription no longer exists,
	/// so the handler can be removed.
	typealias Handler = () -> Bool
	
	// MARK: - Stored Properties
	
	private var handlers: [Handler] = []
	
	// MARK: - Life Cycle
	
	/// Returns the dispatcher of the given item, creating it if needed,
	/// and makes it the item's target.
	///
	/// - Parameter item: The bar button item to observe.
	/// - Returns: The dispatcher of the item.
	static func dispatcher(for item: UIBarButtonItem) -> BarButtonItemTapDispatcher {
		let dispatcher: BarButtonItemTapDispatcher
		if let existing = objc_getAssociatedObject(item, &Keys.dispatcher) as? BarButtonItemTapDispatcher {
			dispatcher = existing
		} else {
			dispatcher = BarButtonItemTapDispatcher()
			objc_setAssociatedObject(
				item,
				&Keys.dispatcher,
				dispatcher,
				.OBJC_ASSOCIATION_RETAIN_NONATOMIC
			)
		}
		item.target = dispatcher
		item.action = #selector(handleTap)
		return dispatcher
	}
	
	// MARK: - Handlers
	
	/// Adds a tap handler.
	///
	/// - Parameter handler: The handler to call on each tap.
	func add(_ handler: @escaping Handler) {
		handlers.append(handler)
	}
	
	// MARK: - Actions
	
	@objc private func handleTap() {
		handlers = handlers.filter { $0() }
	}
	
}

// MARK: - Constants

private extension BarButtonItemTapDispatcher {
	
	/// Keys for associated objects. Only the addresses of these
	/// variables are used, so their values do not matter.
	@MainActor enum Keys {
		static var dispatcher: UInt8 = 0
	}
	
}
#endif
