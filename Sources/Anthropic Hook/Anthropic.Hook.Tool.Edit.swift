extension Anthropic.Hook.Tool {
    @frozen public struct Edit: Hashable {
        public var path: Path
        public var change: Change

        public init(path: Path, change: Change) {
            self.path = path
            self.change = change
        }
    }
}
