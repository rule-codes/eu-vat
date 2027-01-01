# eu-vat

An independent implementation of EU VAT. Not affiliated with, endorsed by or certified by the European Union.

Use this package when you need to check that a European Union VAT identification number has the right shape, and split it into its member-state prefix and the national number.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/eu-vat", branch: "main")`
- `.product(name: "EU VAT", package: "eu-vat")`

## Products

- `EU VAT` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### EU_VAT

- `EU.VAT` (enum)
- `EU.VAT.Identification` (struct)
- `EU.VAT.Identification.Error` (enum)
- `EU.VAT.Identification.Prefix` (enum)
