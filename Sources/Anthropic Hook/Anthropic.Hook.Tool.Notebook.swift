extension Anthropic.Hook.Tool {
    @frozen public struct Notebook: Hashable {
        public var path: Path

        public init(path: Path) {
            self.path = path
        }
    }
}
