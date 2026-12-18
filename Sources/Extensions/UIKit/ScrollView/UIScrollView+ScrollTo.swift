#if os(iOS)
import UIKit

public extension UIScrollView {
	
	/// Scrolls the content to the top edge.
	///
	/// - Parameter animated: Specify `true` to animate the scrolling, `false` to scroll immediately.
	func scrollToTop(animated: Bool) {
		setContentOffset(
			.zero,
			animated: animated
		)
	}
	
	/// Scrolls the content to the bottom edge, taking into account the content and safe area insets.
	///
	/// - Parameter animated: Specify `true` to animate the scrolling, `false` to scroll immediately.
	func scrollToBottom(animated: Bool) {
		let y: CGFloat = contentSize.height
			+ contentInset.bottom
			+ safeAreaInsets.bottom
			- bounds.height
		setContentOffset(
			CGPoint(
				x: 0,
				y: max(y, 0)
			),
			animated: animated
		)
	}
	
}
#endif
