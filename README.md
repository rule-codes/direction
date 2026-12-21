# direction

Use this package when a value needs a two-valued sense along an axis, such as left or right, up or down, forward or backward, future or past, or a plain sign.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/direction", branch: "main")`
- `.product(name: "Direction", package: "direction")`
- `.product(name: "Direction Test Support", package: "direction")`

## Products

- `Direction` (library)
- `Direction Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Direction

- `Direction` (enum)
- `Direction.Chirality` (enum)
- `Direction.Chirality.Value` (typealias)
- `Direction.Depth` (enum)
- `Direction.Horizontal` (enum)
- `Direction.Orientation` (protocol)
- `Direction.Orientation.Value` (typealias)
- `Direction.Oriented` (typealias)
- `Direction.Temporal` (enum)
- `Direction.Vertical` (enum)
- `Direction.Winding` (enum)
- `Direction.Winding.Number` (struct)
- `Direction.Winding.Rule` (enum)
- `Direction.Winding.Value` (typealias)

### Direction_Test_Support

- `Direction.Laws` (enum)

## Laws

- `Direction.Laws.cases(_:)`
- `Direction.Laws.involution(_:)`
- `Direction.Laws.opposition(_:)`
- `Direction.Laws.reconstruction(_:)`
