#if os(iOS)
import UIKit

public extension UICollectionView {
	
	/// Returns a reusable cell of the `Cell` class, configured by the given closure.
	///
	/// The name of the `Cell` class is used as a reuse identifier. If the identifier
	/// has not been registered yet, the class is registered automatically.
	///
	/// ```swift
	/// let cell: ProductCell = collectionView.configuredCell(at: indexPath) {
	///     $0.configure(with: products[indexPath.item])
	/// }
	/// ```
	///
	/// - Parameters:
	///   - indexPath: The index path specifying the location of the cell.
	///   - configurator: A closure that configures the cell.
	/// - Returns: A reusable cell.
	func configuredCell<Cell: UICollectionViewCell>(
		at indexPath: IndexPath,
		configurator: (Cell) -> Void
	) -> Cell {
		let identifier: String = Cell.reuseIdentifier
		if !cellReuseIdentifiersSet.contains(identifier) {
			cellReuseIdentifiersSet.insert(identifier)
			register(
				Cell.self,
				forCellWithReuseIdentifier: identifier
			)
		}
		return cell(
			at: indexPath,
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns a reusable cell of the `Cell` class loaded from a nib, configured by the given closure.
	///
	/// The name of the `Cell` class is used as a nib name and a reuse identifier. If the identifier
	/// has not been registered yet, the nib from the main bundle is registered automatically.
	///
	/// - Parameters:
	///   - indexPath: The index path specifying the location of the cell.
	///   - configurator: A closure that configures the cell.
	/// - Returns: A reusable cell.
	func configuredNibCell<Cell: UICollectionViewCell>(
		at indexPath: IndexPath,
		configurator: (Cell) -> Void
	) -> Cell {
		let identifier: String = Cell.reuseIdentifier
		if !cellReuseIdentifiersSet.contains(identifier) {
			cellReuseIdentifiersSet.insert(identifier)
			
			register(
				UINib(
					nibName: identifier,
					bundle: nil
				),
				forCellWithReuseIdentifier: identifier
			)
		}
		return cell(
			at: indexPath,
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns an empty reusable `UICollectionViewCell`.
	///
	/// Useful as a fallback in `collectionView(_:cellForItemAt:)`.
	///
	/// - Parameter indexPath: The index path specifying the location of the cell.
	/// - Returns: An empty reusable cell.
	func configuredEmptyCell(at indexPath: IndexPath) -> UICollectionViewCell {
		configuredCell(at: indexPath) { _ in }
	}
	
}

// MARK: - Build Cell

private extension UICollectionView {
	
	/// Dequeues a cell with the given reuse identifier and configures it.
	func cell<Cell: UICollectionViewCell>(
		at indexPath: IndexPath,
		reuseIdentifier: String,
		configurator: (Cell) -> Void
	) -> Cell {
		let cell: Cell = dequeueReusableCell(
			withReuseIdentifier: reuseIdentifier,
			for: indexPath
		) as! Cell
		configurator(cell)
		return cell
	}
	
}
#endif
