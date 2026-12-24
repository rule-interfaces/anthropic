extension Anthropic.Hook.Input {
    public enum Error: Swift.Error, Hashable {
        case syntax(JSON.Error)
        case object
        case missing(Swift.String)
    }
}
