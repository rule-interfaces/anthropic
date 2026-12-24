extension Anthropic.Hook {
    @frozen public struct Agent: Hashable, Sendable {
        public var id: ID?
        public var kind: Kind?

        public init(id: ID? = nil, kind: Kind? = nil) {
            self.id = id
            self.kind = kind
        }
    }
}
