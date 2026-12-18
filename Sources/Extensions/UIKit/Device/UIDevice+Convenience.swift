#if os(iOS)
import UIKit

public extension UIDevice {
	
	/// Returns `true` if the current device is an iPad.
	static var isPad: Bool {
		current.userInterfaceIdiom == .pad
	}
	
	/// Returns `true` if the current device is an iPhone.
	static var isPhone: Bool {
		current.userInterfaceIdiom == .phone
	}
	
	/// Returns `true` if the current device is an Apple TV.
	static var isTV: Bool {
		current.userInterfaceIdiom == .tv
	}
	
	/// Returns `true` if the app runs on a Mac with the Mac idiom (Mac Catalyst).
	static var isMac: Bool {
		if #available(iOS 14.0, *) {
			return current.userInterfaceIdiom == .mac
		} else {
			return false
		}
	}
	
	/// Returns `true` if the current interface is CarPlay.
	static var isCarPlay: Bool {
		current.userInterfaceIdiom == .carPlay
	}
	
	/// A Boolean value that indicates whether the device is in a portrait orientation.
	static var isPortrait: Bool {
		current.orientation.isPortrait
	}
	
	/// A Boolean value that indicates whether the device is in a landscape orientation.
	static var isLandscape: Bool {
		current.orientation.isLandscape
	}
	
	/// Returns the battery charge level of the device,
	/// from `0.0` (fully discharged) to `1.0` (100% charged),
	/// or `-1.0` if the battery state is unknown.
	///
	/// Battery monitoring is enabled temporarily if it is disabled.
	static var currentBatteryLevel: Float {
		if current.isBatteryMonitoringEnabled {
			return current.batteryLevel
		} else {
			current.isBatteryMonitoringEnabled = true
			let level = current.batteryLevel
			current.isBatteryMonitoringEnabled = false
			return level
		}
	}
	
	/// Returns the battery power state of the device.
	static var currentBatteryState: UIDevice.BatteryState {
		current.batteryState
	}
	
}
#endif
