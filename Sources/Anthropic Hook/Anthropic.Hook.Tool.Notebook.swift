extension Anthropic.Hook.Tool {
    @frozen public struct Notebook: Hashable, Sendable {
        public var path: Path

        public init(path: Path) {
            self.path = path
        }
    }
}
