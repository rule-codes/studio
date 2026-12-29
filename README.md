# studio

Use this package when something polished or transparent has to mirror the light around it, as a product shot's studio does: a backdrop that runs from the floor through the horizon to the ceiling, and flat panels in front of it, such as softboxes, strips and barred windows.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/studio", branch: "main")`
- `.product(name: "Studio", package: "studio")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Studio` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Studio

- `Studio` (struct)
- `Studio.Backdrop` (struct)
- `Studio.Light` (struct)
- `Studio.Light.Bars` (struct)
