extension Anthropic.Hook.Agent {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Agent.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}
