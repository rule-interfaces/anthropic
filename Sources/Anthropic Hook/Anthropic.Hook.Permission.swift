extension Anthropic.Hook {
    @frozen public struct Permission: Hashable, Sendable {
        public var decision: Decision
        public var reason: Swift.String?

        public init(_ decision: Decision, reason: Swift.String? = nil) {
            self.decision = decision
            self.reason = reason
        }
    }
}
