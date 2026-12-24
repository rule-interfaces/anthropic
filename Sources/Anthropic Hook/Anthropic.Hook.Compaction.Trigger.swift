extension Anthropic.Hook.Compaction {
    @frozen public struct Trigger: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Compaction.Trigger: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Anthropic.Hook.Compaction.Trigger {
    public static var manual: Self { "manual" }

    public static var auto: Self { "auto" }
}
