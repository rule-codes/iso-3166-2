# iso-3166-2

An independent implementation of ISO 3166-2. Not affiliated with, endorsed by or certified by ISO.

Use this package when you need to validate or store the subdivision codes of ISO 3166-2.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/iso-3166-2", branch: "main")`
- `.product(name: "ISO 3166-2", package: "iso-3166-2")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `ISO 3166-2` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ISO_3166_2

- `ISO.3166.2` (enum)
- `ISO.3166.2.Subdivision` (struct)
- `ISO.3166.2.Subdivision.Error` (enum)
- `ISO.3166.2.Territory` (enum)
- `ISO.3166.2.Territory.Error` (enum)
