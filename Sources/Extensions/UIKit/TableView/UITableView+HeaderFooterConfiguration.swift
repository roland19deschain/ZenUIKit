#if os(iOS)
import UIKit

public extension UITableView {
	
	/// Returns a reusable header or footer view of the `HeaderFooter` class, configured by the given closure.
	///
	/// The name of the `HeaderFooter` class is used as a reuse identifier. If the identifier
	/// has not been registered yet, the class is registered automatically.
	///
	/// ```swift
	/// let header: SectionHeader = tableView.configuredHeaderFooter {
	///     $0.title = sections[section].title
	/// }
	/// ```
	///
	/// - Parameter configurator: A closure that configures the header or footer view.
	/// - Returns: A reusable header or footer view.
	func configuredHeaderFooter<HeaderFooter: UITableViewHeaderFooterView>(
		configurator: (HeaderFooter) -> Void
	) -> HeaderFooter {
		let identifier: String = HeaderFooter.reuseIdentifier
		if !headerFooterReuseIdentifiersSet.contains(identifier) {
			headerFooterReuseIdentifiersSet.insert(identifier)
			
			register(
				HeaderFooter.self,
				forHeaderFooterViewReuseIdentifier: identifier
			)
		}
		return headerFooter(
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns a reusable header or footer view of the `HeaderFooter` class loaded from a nib,
	/// configured by the given closure.
	///
	/// The name of the `HeaderFooter` class is used as a nib name and a reuse identifier. If the identifier
	/// has not been registered yet, the nib from the main bundle is registered automatically.
	///
	/// - Parameter configurator: A closure that configures the header or footer view.
	/// - Returns: A reusable header or footer view.
	func configuredNibHeaderFooter<HeaderFooter: UITableViewHeaderFooterView>(
		configurator: (HeaderFooter) -> Void
	) -> HeaderFooter? {
		let identifier: String = HeaderFooter.reuseIdentifier
		if !headerFooterReuseIdentifiersSet.contains(identifier) {
			headerFooterReuseIdentifiersSet.insert(identifier)
			register(
				UINib(
					nibName: identifier,
					bundle: nil
				),
				forHeaderFooterViewReuseIdentifier: identifier
			)
		}
		return headerFooter(
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns an empty reusable `UITableViewHeaderFooterView`.
	var configuredEmptyHeaderFooter: UITableViewHeaderFooterView {
		configuredHeaderFooter { _ in }
	}
	
}

// MARK: - Build Header / Footer View

private extension UITableView {
	
	/// Dequeues a header or footer view with the given reuse identifier and configures it.
	func headerFooter<HeaderFooter: UITableViewHeaderFooterView>(
		reuseIdentifier: String,
		configurator: (HeaderFooter) -> Void
	) -> HeaderFooter {
		let headerFooter: HeaderFooter = dequeueReusableHeaderFooterView(
			withIdentifier: reuseIdentifier
		) as! HeaderFooter
		configurator(headerFooter)
		return headerFooter
	}
	
}
#endif
