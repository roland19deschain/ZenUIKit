// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenUIKit",
	// The library uses UIKit and is built for iOS, including Mac Catalyst and Mac (Designed for iPad).
	// The other platforms are declared with the minimum versions of the dependencies, so that the package
	// still builds for them (for example, for the default "My Mac" destination of Xcode) as an empty module.
	platforms: [
		.iOS(.v26),
		.macCatalyst(.v26),
		.macOS(.v26),
		.tvOS(.v26),
		.watchOS(.v26),
		.visionOS(.v26)
	],
	products: [
		.library(
			name: "ZenUIKit",
			type: .static,
			targets: ["ZenUIKit"]
		)
	],
	dependencies: [
		.package(url: "https://github.com/roland19deschain/ZenSwift", from: "3.0.0"),
		.package(url: "https://github.com/roland19deschain/ZenCoreGraphics", from: "3.0.0")
	],
	targets: [
		.target(
			name: "ZenUIKit",
			dependencies: [
				.product(name: "ZenSwift", package: "zenswift"),
				.product(name: "ZenCoreGraphics", package: "zencoregraphics")
			],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenUIKitTests",
			dependencies: ["ZenUIKit"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
