extension Anthropic.Hook.Input {
    public enum Error: Swift.Error, Hashable {
        case syntax(IETF.RFC.`8259`.Error)
        case object
        case missing(Swift.String)
    }
}
