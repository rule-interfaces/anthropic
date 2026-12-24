extension Anthropic.Hook.Tool {
    @frozen public struct Multiedit: Hashable, Sendable {
        public var path: Path
        public var changes: [Anthropic.Hook.Tool.Edit.Change]

        public init(path: Path, changes: [Anthropic.Hook.Tool.Edit.Change]) {
            self.path = path
            self.changes = changes
        }
    }
}
