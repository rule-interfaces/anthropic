extension Anthropic.Hook.Event {
    @frozen public struct Name: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Event.Name: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Anthropic.Hook.Event.Name: CustomStringConvertible {
    public var description: Swift.String { rawValue }
}

extension Anthropic.Hook.Event.Name {
    public static var preToolUse: Self { "PreToolUse" }

    public static var postToolUse: Self { "PostToolUse" }

    public static var sessionStart: Self { "SessionStart" }

    public static var postCompact: Self { "PostCompact" }
}
