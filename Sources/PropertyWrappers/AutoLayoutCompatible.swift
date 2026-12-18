#if os(iOS)
import UIKit

/// A property wrapper that prepares a view for Auto Layout by setting
/// its `translatesAutoresizingMaskIntoConstraints` to `false`.
///
/// ```swift
/// @AutoLayoutCompatible var titleLabel = UILabel()
/// ```
@MainActor @propertyWrapper public struct AutoLayoutCompatible<T: UIView> {

	/// The wrapped view. A newly assigned view is also prepared for Auto Layout.
	public var wrappedValue: T {
		didSet {
			wrappedValue.translatesAutoresizingMaskIntoConstraints = false
		}
	}

	/// Creates the property wrapper and prepares the view for Auto Layout.
	///
	/// - Parameter wrappedValue: The view to wrap.
	public init(wrappedValue: T) {
		self.wrappedValue = wrappedValue
		wrappedValue.translatesAutoresizingMaskIntoConstraints = false
	}

}
#endif
