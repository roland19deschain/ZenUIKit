#if os(iOS)
import UIKit

/// A `UIReferenceLibraryViewController` that calls a closure when it is dismissed.
public final class ReferenceLibraryViewController: UIReferenceLibraryViewController {
	
	// MARK: - Stored Properties - Closures
	
	/// A closure called when the view controller is dismissed.
	public var completion: (() -> Void)?
	
	// MARK: - Life Cycle
	
	public override func viewWillDisappear(_ animated: Bool) {
		super.viewWillDisappear(animated)
		
		guard isBeingDismissed else {
			return
		}
		completion?()
	}
	
}
#endif
