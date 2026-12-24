# anthropic

Use this package when a program starts a run of a scheduled task saved on claude.ai, or answers a hook of Claude Code.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/anthropic", branch: "main")`
- `.product(name: "Anthropic", package: "anthropic")`
- `.product(name: "Anthropic API", package: "anthropic")`
- `.product(name: "Anthropic Hook", package: "anthropic")`
- `.product(name: "Anthropic HTTP Client", package: "anthropic")`
- `.product(name: "Anthropic Test Support", package: "anthropic")`

## Products

- `Anthropic` (library)
- `Anthropic API` (library)
- `Anthropic Hook` (library)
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

### Anthropic_API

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

### Anthropic_Hook

- `Anthropic.Hook` (enum)
- `Anthropic.Hook.Agent` (struct)
- `Anthropic.Hook.Agent.ID` (struct)
- `Anthropic.Hook.Agent.Kind` (struct)
- `Anthropic.Hook.Compaction` (struct)
- `Anthropic.Hook.Compaction.Trigger` (struct)
- `Anthropic.Hook.Event` (enum)
- `Anthropic.Hook.Event.Name` (struct)
- `Anthropic.Hook.Input` (struct)
- `Anthropic.Hook.Input.Error` (enum)
- `Anthropic.Hook.Output` (struct)
- `Anthropic.Hook.Output.Specific` (enum)
- `Anthropic.Hook.Permission` (struct)
- `Anthropic.Hook.Permission.Decision` (enum)
- `Anthropic.Hook.Permission.Mode` (struct)
- `Anthropic.Hook.Session` (enum)
- `Anthropic.Hook.Session.ID` (struct)
- `Anthropic.Hook.Session.Source` (struct)
- `Anthropic.Hook.Tool` (enum)
- `Anthropic.Hook.Tool.Bash` (struct)
- `Anthropic.Hook.Tool.Call` (struct)
- `Anthropic.Hook.Tool.Edit` (struct)
- `Anthropic.Hook.Tool.Edit.Change` (struct)
- `Anthropic.Hook.Tool.Multiedit` (struct)
- `Anthropic.Hook.Tool.Name` (struct)
- `Anthropic.Hook.Tool.Notebook` (struct)
- `Anthropic.Hook.Tool.Use` (enum)
- `Anthropic.Hook.Tool.Use.ID` (struct)
- `Anthropic.Hook.Tool.Write` (struct)

### Anthropic_Test_Support

- `Anthropic.API.Laws` (enum)

## Operations

### `Anthropic.Routines`

- `fire(id:_:)`: `POST /`

## Laws

- `Anthropic.API.Laws.answers(_:_:at:as:)`
- `Anthropic.API.Laws.reads(_:)`
