#if os(iOS)
import UIKit

extension UITableView {
	
	/// Returns a set of cell reuse identifiers, registered in this table view for reuse.
	var cellReuseIdentifiersSet: Set<String> {
		get {
			(objc_getAssociatedObject(
				self,
				&Keys.cellReuseIdentifiers
			) as? Set<String>) ?? Set()
		}
		set {
			objc_setAssociatedObject(
				self,
				&Keys.cellReuseIdentifiers,
				newValue,
				.OBJC_ASSOCIATION_RETAIN_NONATOMIC
			)
		}
	}
	
	/// Returns a set of header and footer reuse identifiers, registered in this table view for reuse.
	var headerFooterReuseIdentifiersSet: Set<String> {
		get {
			(objc_getAssociatedObject(
				self,
				&Keys.headerFooterReuseIdentifiers
			) as? Set<String>) ?? Set()
		}
		set {
			objc_setAssociatedObject(
				self,
				&Keys.headerFooterReuseIdentifiers,
				newValue,
				.OBJC_ASSOCIATION_RETAIN_NONATOMIC
			)
		}
	}
	
}

// MARK: - Constants

private extension UITableView {
	
	/// Keys for associated objects. Only the addresses of these
	/// variables are used, so their values do not matter.
	@MainActor enum Keys {
		static var cellReuseIdentifiers: UInt8 = 0
		static var headerFooterReuseIdentifiers: UInt8 = 0
	}
	
}
#endif
