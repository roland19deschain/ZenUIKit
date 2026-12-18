#if os(iOS)
import Foundation

/// A marker protocol that adds Combine publishers to UIKit types.
///
/// `UIView`, `UIControl` and `UIBarButtonItem` already conform to it.
/// The publishers must be subscribed to on the main thread.
@MainActor public protocol CombineCompatible {}
#endif
