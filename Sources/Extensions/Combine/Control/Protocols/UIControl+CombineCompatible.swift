#if os(iOS)
import UIKit
import Combine

// MARK: - Publishers

public extension CombineCompatible where Self: UIControl {
	
	/// A publisher that emits the control on each `.touchUpInside` event.
	///
	/// ```swift
	/// button.tapEventPublisher
	///     .sink { _ in viewModel.submit() }
	///     .store(in: &cancellables)
	/// ```
	var tapEventPublisher: AnyPublisher<Self, Never> {
		publisher(for: .touchUpInside)
	}
	
	/// A publisher that emits the control on each `.valueChanged` event.
	///
	/// ```swift
	/// slider.valueChangedPublisher
	///     .map(\.value)
	///     .sink { viewModel.volume = $0 }
	///     .store(in: &cancellables)
	/// ```
	var valueChangedPublisher: AnyPublisher<Self, Never> {
		publisher(for: .valueChanged)
	}
	
	/// Returns a publisher that emits the control each time one of the given events occurs.
	///
	/// - Parameter events: The control events to observe.
	/// - Returns: A publisher that emits the control.
	func publisher(for events: Self.Event) -> AnyPublisher<Self, Never> {
		ControlPublisher(
			control: self,
			events: events
		).eraseToAnyPublisher()
	}
	
}
#endif
