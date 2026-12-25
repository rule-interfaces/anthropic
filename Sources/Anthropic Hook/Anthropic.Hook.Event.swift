extension Anthropic.Hook {
    public enum Event: Hashable {
        case preToolUse(Anthropic.Hook.Tool.Call)
        case postToolUse(Anthropic.Hook.Tool.Call, response: JSON)
        case sessionStart(Anthropic.Hook.Session.Source)
        case postCompact(Anthropic.Hook.Compaction)
        case other(Name)
    }
}

extension Anthropic.Hook.Event {
    public var name: Name {
        switch self {
        case .preToolUse: .preToolUse
        case .postToolUse: .postToolUse
        case .sessionStart: .sessionStart
        case .postCompact: .postCompact
        case .other(let name): name
        }
    }
}

extension Anthropic.Hook.Event {
    init(members: JSON) throws(Anthropic.Hook.Input.Error) {
        guard let name = Swift.String(members["hook_event_name"] as JSON?) else {
            throw .missing("hook_event_name")
        }
        switch Name(rawValue: name) {
        case .preToolUse:
            self = .preToolUse(try Anthropic.Hook.Tool.Call(members: members))

        case .postToolUse:
            guard let response = members.dictionary?["tool_response"] else { throw .missing("tool_response") }
            self = .postToolUse(try Anthropic.Hook.Tool.Call(members: members), response: response)

        case .sessionStart:
            guard let source = Swift.String(members["source"] as JSON?) else { throw .missing("source") }
            self = .sessionStart(Anthropic.Hook.Session.Source(rawValue: source))

        case .postCompact:
            guard let trigger = Swift.String(members["trigger"] as JSON?) else { throw .missing("trigger") }
            self = .postCompact(
                Anthropic.Hook.Compaction(
                    trigger: Anthropic.Hook.Compaction.Trigger(rawValue: trigger),
                    summary: Swift.String(members["compact_summary"] as JSON?)
                )
            )

        case let other:
            self = .other(other)
        }
    }
}

extension Anthropic.Hook.Event: Swift.Sendable {}
