# resend-api

Use this package when a program calls Resend's API or sends its mail through Resend.

Class: composition.

Independent of Resend (Plus Five Five, Inc.): not affiliated with or endorsed by it. The contracts and types are generated from Resend's own OpenAPI description ([resend/resend-openapi](https://github.com/resend/resend-openapi), MIT), pinned at `Tests/Fixtures/openapi.json` as of commit fa5aa804 (version 1.5.1).

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

The API description in `Tests/Fixtures/openapi.json` keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.

## Install

- `.package(url: "https://github.com/rule-interfaces/resend-api", branch: "main")`
- `.product(name: "Resend", package: "resend-api")`
- `.product(name: "Resend HTTP Client", package: "resend-api")`
- `.product(name: "Resend Sender", package: "resend-api")`
- `.product(name: "Resend Test Support", package: "resend-api")`

## Products

- `Resend` (library)
- `Resend HTTP Client` (library)
- `Resend Sender` (library)
- `Resend Test Support` (library)

## Traits

- `HTTPClient`
- `Mail`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27
