# anthropic

Use this package when a program starts a run of a scheduled task saved on claude.ai.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/anthropic", branch: "main")`
- `.product(name: "Anthropic", package: "anthropic")`
- `.product(name: "Anthropic HTTP Client", package: "anthropic")`
- `.product(name: "Anthropic Test Support", package: "anthropic")`

## Products

- `Anthropic` (library)
- `Anthropic HTTP Client` (library)
- `Anthropic Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Anthropic

- `Anthropic` (enum)
- `Anthropic.API` (struct)
- `Anthropic.API.Interface` (protocol)
- `Anthropic.Error` (struct)
- `Anthropic.Error.Envelope` (struct)
- `Anthropic.Failure` (enum)
- `Anthropic.Failure.Refusal` (struct)
- `Anthropic.Failure.Refusal.Body` (typealias)
- `Anthropic.Failure.Refusal.Buffer` (typealias)
- `Anthropic.Failure.Refusal.Failure` (typealias)
- `Anthropic.Failure.Refusal.Input` (typealias)
- `Anthropic.Failure.Refusal.Output` (typealias)
- `Anthropic.Routine` (enum)
- `Anthropic.Routine.Fire` (struct)
- `Anthropic.Routine.Fired` (struct)
- `Anthropic.Routine.ID` (struct)
- `Anthropic.Routines` (struct)
- `Anthropic.Routines.Interface` (protocol)

### Anthropic_Test_Support

- `Anthropic.API.Laws` (enum)

## Operations

### `Anthropic.Routines`

- `fire(id:_:)`: `POST /`

## Laws

- `Anthropic.API.Laws.answers(_:_:at:as:)`
- `Anthropic.API.Laws.reads(_:)`
