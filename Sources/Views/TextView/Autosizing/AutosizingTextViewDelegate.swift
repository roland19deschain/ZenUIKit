#if os(iOS)
import Foundation

/// The interface for receiving layout updates of an `AutosizingTextView`.
@MainActor public protocol AutosizingTextViewDelegate: AnyObject {
	
	/// Tells the delegate that the text view updated its intrinsic content size
	/// or scroll availability.
	///
	/// - Parameter textView: The text view that updated its layout.
	func autosizingTextViewDidUpdateLayout(textView: AutosizingTextView)
	
}
#endif
