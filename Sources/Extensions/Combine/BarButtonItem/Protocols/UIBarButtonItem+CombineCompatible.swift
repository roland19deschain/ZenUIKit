#if os(iOS)
import UIKit
import Combine

// MARK: - CombineCompatible

extension UIBarButtonItem: CombineCompatible {}

// MARK: - Publishers

public extension CombineCompatible where Self: UIBarButtonItem {
	
	/// A publisher that emits the bar button item each time it is tapped.
	///
	/// ```swift
	/// doneButton.tapPublisher
	///     .sink { _ in viewModel.save() }
	///     .store(in: &cancellables)
	/// ```
	///
	/// - Note: Subscribing replaces the item's `target` and `action`.
	///   Several subscriptions to the same item receive every tap.
	var tapPublisher: AnyPublisher<Self, Never> {
		BarButtonItemPublisher(item: self).eraseToAnyPublisher()
	}
	
}
#endif
