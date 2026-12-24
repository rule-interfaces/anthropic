extension Anthropic.Hook {
    @frozen public struct Compaction: Hashable {
        public var trigger: Trigger
        public var summary: Swift.String?

        public init(trigger: Trigger, summary: Swift.String? = nil) {
            self.trigger = trigger
            self.summary = summary
        }
    }
}
