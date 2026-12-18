#if os(iOS)
import UIKit

/// Generates images programmatically.
public struct ImageGenerator: Sendable {
	
	// MARK: - Life Cycle
	
	/// Creates an image generator.
	public init() {}
	
}

// MARK: - Image Generation

public extension ImageGenerator {
	
	/// Generates an image with a radial gradient from the center to the edges.
	///
	/// The image is rendered with the scale of the main screen.
	///
	/// ```swift
	/// let glow = ImageGenerator().radialGradientImage(
	///     size: CGSize(width: 12, height: 12),
	///     outerColor: .white.withAlphaComponent(0),
	///     innerColor: .white
	/// )
	/// ```
	///
	/// - Parameters:
	///   - size: The size of the image, in points.
	///   - outerColor: The color at the edge of the gradient (can be transparent).
	///   - innerColor: The color at the center of the gradient (can be transparent).
	/// - Returns: The generated image, or an empty image if the gradient cannot be created.
	func radialGradientImage(
		size: CGSize,
		outerColor: UIColor,
		innerColor: UIColor
	) -> UIImage {
		guard let gradient = CGGradient(
			colorsSpace: CGColorSpaceCreateDeviceRGB(),
			colors: [outerColor.cgColor, innerColor.cgColor] as CFArray,
			locations: [1, 0]
		) else {
			return UIImage()
		}
		let center = CGPoint(x: size.width / 2, y: size.height / 2)
		return UIGraphicsImageRenderer(
			size: size,
			opaque: false,
			scale: UIGraphicsImageRendererFormat.preferred().scale
		).image { context in
			context.cgContext.drawRadialGradient(
				gradient,
				startCenter: center,
				startRadius: 0,
				endCenter: center,
				endRadius: size.width / 2,
				options: .drawsAfterEndLocation
			)
		}
	}
	
}
#endif
