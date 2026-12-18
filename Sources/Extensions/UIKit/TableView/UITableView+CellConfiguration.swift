#if os(iOS)
import UIKit

public extension UITableView {
	
	/// Returns a reusable cell of the `Cell` class, configured by the given closure.
	///
	/// The name of the `Cell` class is used as a reuse identifier. If the identifier
	/// has not been registered yet, the class is registered automatically.
	///
	/// ```swift
	/// let cell: ProductCell = tableView.configuredCell(at: indexPath) {
	///     $0.configure(with: products[indexPath.row])
	/// }
	/// ```
	///
	/// - Parameters:
	///   - indexPath: The index path specifying the location of the cell.
	///   - configurator: A closure that configures the cell.
	/// - Returns: A reusable cell.
	func configuredCell<Cell: UITableViewCell>(
		at indexPath: IndexPath,
		configurator: (Cell) -> Void
	) -> Cell {
		let identifier: String = Cell.reuseIdentifier
		if !cellReuseIdentifiersSet.contains(identifier) {
			cellReuseIdentifiersSet.insert(identifier)
			
			register(
				Cell.self,
				forCellReuseIdentifier: identifier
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
	func configuredNibCell<Cell: UITableViewCell>(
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
				forCellReuseIdentifier: identifier
			)
		}
		return cell(
			at: indexPath,
			reuseIdentifier: identifier,
			configurator: configurator
		)
	}
	
	/// Returns an empty reusable `UITableViewCell`.
	///
	/// Useful as a fallback in `tableView(_:cellForRowAt:)`.
	///
	/// - Parameter indexPath: The index path specifying the location of the cell.
	/// - Returns: An empty reusable cell.
	func configuredEmptyCell(at indexPath: IndexPath) -> UITableViewCell {
		configuredCell(at: indexPath) { _ in }
	}
	
}

// MARK: - Build Cell

private extension UITableView {
	
	/// Dequeues a cell with the given reuse identifier and configures it.
	func cell<Cell: UITableViewCell>(
		at indexPath: IndexPath,
		reuseIdentifier: String,
		configurator: (Cell) -> Void
	) -> Cell {
		let cell: Cell = dequeueReusableCell(
			withIdentifier: reuseIdentifier,
			for: indexPath
		) as! Cell
		configurator(cell)
		return cell
	}
	
}
#endif
