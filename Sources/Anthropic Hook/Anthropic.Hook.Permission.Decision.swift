extension Anthropic.Hook.Permission {
    // SOURCE: Claude Code hooks reference, PreToolUse decision control
    @frozen public enum Decision: Swift.String, Hashable, Sendable {
        case allow
        case deny
        case ask
        case `defer`
    }
}
