extension Anthropic.Hook.Session {
    @frozen public struct Source: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Session.Source: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Anthropic.Hook.Session.Source {
    public static var startup: Self { "startup" }

    public static var resume: Self { "resume" }

    public static var clear: Self { "clear" }

    public static var compact: Self { "compact" }

    public static var fork: Self { "fork" }
}
