extension Anthropic.Hook.Tool {
    @frozen public struct Write: Hashable {
        public var path: Path
        public var content: Swift.String

        public init(path: Path, content: Swift.String) {
            self.path = path
            self.content = content
        }
    }
}
