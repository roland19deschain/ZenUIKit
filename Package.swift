// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenUIKit",
	platforms: [.iOS(.v26)],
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
