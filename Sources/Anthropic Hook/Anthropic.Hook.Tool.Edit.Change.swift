extension Anthropic.Hook.Tool.Edit {
    @frozen public struct Change: Hashable, Sendable {
        public var old: Swift.String
        public var new: Swift.String

        public init(old: Swift.String, new: Swift.String) {
            self.old = old
            self.new = new
        }
    }
}

extension Anthropic.Hook.Tool.Edit.Change {
    init?(members: JSON) {
        guard let old = Swift.String(members["old_string"] as JSON?),
            let new = Swift.String(members["new_string"] as JSON?)
        else { return nil }
        self.init(old: old, new: new)
    }
}
