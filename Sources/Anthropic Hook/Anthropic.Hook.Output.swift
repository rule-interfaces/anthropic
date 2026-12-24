extension Anthropic.Hook {
    @frozen public struct Output: Hashable, Sendable {
        public var message: Swift.String?
        public var specific: Specific?

        public init(message: Swift.String? = nil, specific: Specific? = nil) {
            self.message = message
            self.specific = specific
        }
    }
}

extension Anthropic.Hook.Output {
    public var json: JSON {
        var members: [(Swift.String, JSON)] = []
        if let message {
            members.append(("systemMessage", .string(message)))
        }
        if let specific {
            members.append(("hookSpecificOutput", specific.json))
        }
        return .object(members)
    }
}
