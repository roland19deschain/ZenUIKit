#if os(iOS)
import UIKit

extension UICollectionView {
	
	/// Returns a set of cell reuse identifiers, registered in this collection view for reuse.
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
	
	/// Returns a set of supplementary view registration keys (`<kind>.<reuse identifier>`),
	/// registered in this collection view for reuse.
	var supplementaryReuseIdentifiersSet: Set<String> {
		get {
			(objc_getAssociatedObject(
				self,
				&Keys.supplementaryReuseIdentifiers
			) as? Set<String>) ?? Set()
		}
		set {
			objc_setAssociatedObject(
				self,
				&Keys.supplementaryReuseIdentifiers,
				newValue,
				.OBJC_ASSOCIATION_RETAIN_NONATOMIC
			)
		}
	}
	
}

// MARK: - Constants

private extension UICollectionView {
	
	/// Keys for associated objects. Only the addresses of these
	/// variables are used, so their values do not matter.
	@MainActor enum Keys {
		static var cellReuseIdentifiers: UInt8 = 0
		static var supplementaryReuseIdentifiers: UInt8 = 0
	}
	
}
#endif
