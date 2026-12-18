# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project overview

ZenUIKit is a library of UIKit extensions, views, view controllers, transition animators
and Combine publishers for UIKit controls.

- Distribution: **Swift Package Manager only** (CocoaPods support was dropped — do not add a podspec).
- Swift tools version: **6.4**, language mode: **Swift 6** (strict concurrency checking is on).
- Platform: **iOS 26+**, including Mac Catalyst and Mac (Designed for iPad).
  Every source file is wrapped in `#if os(iOS)`, and the manifest declares macOS, tvOS, watchOS and visionOS 26
  with the minimum versions of the dependencies: on those platforms the module is empty, but the package builds,
  for example for the default "My Mac" destination of Xcode. Keep both when adding files or changing dependencies.
- Product: a single **static** library `ZenUIKit`.
- Dependencies (sibling libraries of the same author):
  - [ZenSwift](https://github.com/roland19deschain/ZenSwift) — Swift standard library extensions.
  - [ZenCoreGraphics](https://github.com/roland19deschain/ZenCoreGraphics) — Core Graphics extensions.

## Layout

```
Package.swift
Sources/
  Extensions/
    Combine/            CombineCompatible + publishers for UIControl, UIBarButtonItem and gestures
    CoreGraphics/       extensions of Core Graphics types that need UIKit
    Swift/              extensions of Swift types that need UIKit
    UIKit/<Type>/<Type>+<Feature>.swift
  Generators/           ImageGenerator
  PropertyWrappers/     @AutoLayoutCompatible
  Protocols/            LayoutGroupProtocol, SuperviewProtocol
  ResultBuilders/       AutoLayoutBuilder (NSLayoutConstraint.activate { ... }, addSubview(_:) { ... })
  TransitionAnimators/  UIViewControllerAnimatedTransitioning implementations
  ViewControllers/, Views/   reusable UIKit components
Tests/ZenUIKitTests.swift   XCTest target (currently empty)
```

## Build & test

UIKit is not available on macOS, so `swift build` produces an empty module — build and test with Xcode:

```bash
xcodebuild -scheme ZenUIKit -destination 'generic/platform=iOS' build
xcodebuild test -scheme ZenUIKit -destination 'platform=iOS Simulator,name=<any iPhone>'
# the package must also build for the other destinations, including the default "My Mac":
xcodebuild -scheme ZenUIKit -destination 'platform=macOS' build
xcodebuild -scheme ZenUIKit -destination 'platform=macOS,variant=Mac Catalyst' build
xcodebuild -scheme ZenUIKit -destination 'platform=macOS,variant=Designed for iPad' build
xcodebuild -scheme ZenUIKit -destination 'generic/platform=tvOS' build
xcodebuild -scheme ZenUIKit -destination 'generic/platform=watchOS' build
xcodebuild -scheme ZenUIKit -destination 'generic/platform=visionOS' build
```

After code changes, build and run the tests to verify them; the build must stay free of warnings.
Tests without a host application cannot use `UIControl.sendActions(for:)` (there is no `UIApplication`).

## Conventions

### Files and naming
- One feature per file, named `<ExtendedType>+<Feature>.swift`, placed in a folder named after the type.
- Every file imports only what it needs (`UIKit`, `Combine`, `ZenSwift`, `ZenCoreGraphics`).

### Code style
- Indent with **tabs**.
- Public extensions are declared as `public extension Type { ... }` with a blank line
  after the opening brace and before the closing brace.
- Long calls are split one argument per line (see existing files).
- Group declarations with `// MARK: - <Section>` comments.

### Public API
- The library is consumed by other projects: **do not rename, remove or change signatures/behaviour
  of public declarations** unless explicitly requested. Additive changes are fine.

### Concurrency (Swift 6)
- UIKit types are `@MainActor`. Protocols, property wrappers, result builders and generic extensions
  that touch UIKit objects (e.g. `extension Array where Element: UIView`) are marked `@MainActor`.
- Delegate and provider protocols used by UIKit components are `@MainActor`, so that
  view controllers can conform to them without `nonisolated`.
- No mutable global or static state. Keys for associated objects are `static var` inside
  a `@MainActor` enum and are passed by address (`&Keys.key`).
- Combine publishers configure UIKit objects in `receive(subscriber:)` via `MainActor.assumeIsolated`:
  they must be subscribed to on the main thread.
- Use `traitCollection.displayScale` or `UIGraphicsImageRendererFormat.preferred()` instead of
  the deprecated `UIScreen.main`.
- Value types (enums, empty structs) are marked `Sendable`.

### Documentation
Every public declaration has a `///` doc comment (no `/** */` blocks) in the following order:

````swift
/// One-sentence summary of what the declaration returns or does.
///
/// Optional discussion: edge cases, `nil` results, preconditions.
///
/// ```swift
/// cardView.round(corners: [.topLeft, .topRight], radius: 16)
/// ```
///
/// - Parameters:
///   - corners: The corners to round.
///   - radius: The radius of each corner oval.
func round(corners: [Corner], radius: CGFloat)
````

- Use `- Parameter name:` for a single parameter and `- Parameters:` with an indented list for several.
- Use `- Returns:`, `- Throws:`, `- Important:` / `- Warning:` (e.g. for private UIKit view hierarchy hacks).
- Code examples use fenced ```` ```swift ```` blocks.
- Refer to code with backticks (`nil`, `true`, `UIView`), write "a Boolean value" for `Bool` results.
- Overrides and members that implement protocol requirements inherit their documentation.

## Repository rules
- Do not commit, push, tag or create branches unless the maintainer explicitly asks; leave changes in the working tree for review.
- `LICENSE` intentionally has no year in the copyright line.
