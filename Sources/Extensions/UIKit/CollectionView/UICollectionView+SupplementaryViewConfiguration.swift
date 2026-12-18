#if os(iOS)
import UIKit

public extension UICollectionView {
	
	/// Returns a reusable supplementary view of the `SupplementaryView` class, configured by the given closure.
	///
	/// The name of the `SupplementaryView` class is used as a reuse identifier. If the class
	/// has not been registered for `kind` yet, it is registered automatically.
	///
	/// ```swift
	/// let header: SectionHeader = collectionView.configuredSupplementaryView(
	///     at: indexPath,
	///     of: UICollectionView.elementKindSectionHeader
	/// ) {
	///     $0.title = sections[indexPath.section].title
	/// }
	/// ```
	///
	/// - Parameters:
	///   - indexPath: The index path specifying the location of the supplementary view.
	///   - kind: The kind of supplementary view, defined by the layout object.
	///   - configurator: A closure that configures the supplementary view.
	/// - Returns: A reusable supplementary view.
	func configuredSupplementaryView<SupplementaryView: UICollectionReusableView>(
		at indexPath: IndexPath,
		of kind: String,
		configurator: (SupplementaryView) -> Void
	) -> SupplementaryView {
		let identifier: String = SupplementaryView.reuseIdentifier
		// The same view class may be registered for several kinds (e.g. header and footer).
		let registrationKey: String = "\(kind).\(identifier)"
		if !supplementaryReuseIdentifiersSet.contains(registrationKey) {
			supplementaryReuseIdentifiersSet.insert(registrationKey)
			register(
				SupplementaryView.self,
				forSupplementaryViewOfKind: kind,
				withReuseIdentifier: identifier
			)
		}
		return supplementaryView(
			of: kind,
			at: indexPath,
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns a reusable supplementary view of the `SupplementaryView` class loaded from a nib,
	/// configured by the given closure.
	///
	/// The name of the `SupplementaryView` class is used as a nib name and a reuse identifier.
	/// If the nib has not been registered for `kind` yet, the nib from the main bundle is registered automatically.
	///
	/// - Parameters:
	///   - kind: The kind of supplementary view, defined by the layout object.
	///   - indexPath: The index path specifying the location of the supplementary view.
	///   - configurator: A closure that configures the supplementary view.
	/// - Returns: A reusable supplementary view.
	func configuredNibSupplementaryView<SupplementaryView: UICollectionReusableView>(
		of kind: String,
		at indexPath: IndexPath,
		configurator: (SupplementaryView) -> Void
	) -> SupplementaryView? {
		let identifier: String = SupplementaryView.reuseIdentifier
		// The same view class may be registered for several kinds (e.g. header and footer).
		let registrationKey: String = "\(kind).\(identifier)"
		if !supplementaryReuseIdentifiersSet.contains(registrationKey) {
			supplementaryReuseIdentifiersSet.insert(registrationKey)
			register(
				UINib(
					nibName: identifier,
					bundle: nil
				),
				forSupplementaryViewOfKind: kind,
				withReuseIdentifier: identifier
			)
		}
		return supplementaryView(
			of: kind,
			at: indexPath,
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns an empty reusable `UICollectionReusableView`.
	///
	/// - Parameters:
	///   - indexPath: The index path specifying the location of the supplementary view.
	///   - kind: The kind of supplementary view, defined by the layout object.
	/// - Returns: An empty reusable supplementary view.
	func configuredEmptySupplementaryView(
		at indexPath: IndexPath,
		of kind: String
	) -> UICollectionReusableView {
		configuredSupplementaryView(
			at: indexPath,
			of: kind
		) { _ in }
	}
	
}

// MARK: - Build Supplementary View

private extension UICollectionView {
	
	/// Dequeues a supplementary view with the given reuse identifier and configures it.
	func supplementaryView<SupplementaryView: UICollectionReusableView>(
		of kind: String,
		at indexPath: IndexPath,
		reuseIdentifier: String,
		configurator: (SupplementaryView) -> Void
	) -> SupplementaryView {
		let supplementaryView: SupplementaryView = dequeueReusableSupplementaryView(
			ofKind: kind,
			withReuseIdentifier: reuseIdentifier,
			for: indexPath
		) as! SupplementaryView
		configurator(supplementaryView)
		return supplementaryView
	}
	
}
#endif
