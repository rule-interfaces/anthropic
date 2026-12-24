extension Anthropic.Hook.Permission {
    @frozen public struct Mode: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Permission.Mode: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Anthropic.Hook.Permission.Mode {
    public static var `default`: Self { "default" }

    public static var plan: Self { "plan" }

    public static var acceptEdits: Self { "acceptEdits" }

    public static var auto: Self { "auto" }

    public static var dontAsk: Self { "dontAsk" }

    public static var bypassPermissions: Self { "bypassPermissions" }
}
