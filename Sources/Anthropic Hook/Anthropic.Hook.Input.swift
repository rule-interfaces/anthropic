public import Cardinal

extension Anthropic.Hook {
    public struct Input: Hashable {
        public let members: JSON
        public let event: Anthropic.Hook.Event

        public init(members: JSON) throws(Error) {
            guard members.isObject else { throw .object }
            self.members = members
            self.event = try Anthropic.Hook.Event(members: members)
        }
    }
}

extension Anthropic.Hook.Input {
    public static var depth: Cardinal { 64 }

    public init(_ text: Swift.String) throws(Error) {
        let members: JSON
        do throws(IETF.RFC.`8259`.Error) {
            members = JSON(try JSON.Decode.parse(text, depth: Self.depth))
        } catch {
            throw .syntax(error)
        }
        try self.init(members: members)
    }
}

extension Anthropic.Hook.Input {
    public var session: Anthropic.Hook.Session.ID? {
        Swift.String(members["session_id"] as JSON?).map { .init(rawValue: $0) }
    }

    public var transcript: Path? {
        Path(member: members["transcript_path"])
    }

    public var directory: Path? {
        Path(member: members["cwd"])
    }

    public var mode: Anthropic.Hook.Permission.Mode? {
        Swift.String(members["permission_mode"] as JSON?).map { .init(rawValue: $0) }
    }

    public var agent: Anthropic.Hook.Agent? {
        let id = Swift.String(members["agent_id"] as JSON?)
        let kind = Swift.String(members["agent_type"] as JSON?)
        guard id != nil || kind != nil else { return nil }
        return Anthropic.Hook.Agent(
            id: id.map { .init(rawValue: $0) },
            kind: kind.map { .init(rawValue: $0) }
        )
    }
}

extension Anthropic.Hook.Input: Swift.Sendable {}
