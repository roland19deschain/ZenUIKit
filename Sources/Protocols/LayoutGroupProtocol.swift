#if os(iOS)
import UIKit

/// A type that provides a group of layout constraints for `AutoLayoutBuilder`.
///
/// `NSLayoutConstraint` and arrays of constraints conform to it.
@MainActor public protocol LayoutGroupProtocol {

	/// The constraints of the group.
	var constraints: [NSLayoutConstraint] { get }

}

extension NSLayoutConstraint: LayoutGroupProtocol {

	/// Returns an array with the receiver.
	public var constraints: [NSLayoutConstraint] {
		[self]
	}
}

extension Array: LayoutGroupProtocol where Element: NSLayoutConstraint {

	/// Returns the array itself.
	public var constraints: [NSLayoutConstraint] {
		self
	}

}
#endif
