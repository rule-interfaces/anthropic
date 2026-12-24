extension Anthropic.Hook.Tool {
    @frozen public struct Name: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension Anthropic.Hook.Tool.Name: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
}

extension Anthropic.Hook.Tool.Name {
    public static var bash: Self { "Bash" }

    public static var write: Self { "Write" }

    public static var edit: Self { "Edit" }

    public static var multiedit: Self { "MultiEdit" }

    public static var notebook: Self { "NotebookEdit" }
}
