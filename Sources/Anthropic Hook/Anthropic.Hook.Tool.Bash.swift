extension Anthropic.Hook.Tool {
    @frozen public struct Bash: Hashable, Sendable {
        public var command: Swift.String

        public init(command: Swift.String) {
            self.command = command
        }
    }
}
