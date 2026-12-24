extension Anthropic.Hook.Tool {
    @frozen public struct Call: Hashable {
        public var name: Name
        public var input: JSON
        public var id: Anthropic.Hook.Tool.Use.ID?

        public init(name: Name, input: JSON, id: Anthropic.Hook.Tool.Use.ID? = nil) {
            self.name = name
            self.input = input
            self.id = id
        }
    }
}

extension Anthropic.Hook.Tool.Call {
    init(members: JSON) throws(Anthropic.Hook.Input.Error) {
        guard let name = Swift.String(members["tool_name"] as JSON?) else { throw .missing("tool_name") }
        guard let input = members.dictionary?["tool_input"] else { throw .missing("tool_input") }
        self.init(
            name: .init(rawValue: name),
            input: input,
            id: Swift.String(members["tool_use_id"] as JSON?).map { .init(rawValue: $0) }
        )
    }
}

extension Anthropic.Hook.Tool.Call {
    public var bash: Anthropic.Hook.Tool.Bash? {
        guard name == .bash, let command = Swift.String(input["command"] as JSON?) else { return nil }
        return .init(command: command)
    }

    public var write: Anthropic.Hook.Tool.Write? {
        guard name == .write,
            let path = Path(member: input["file_path"]),
            let content = Swift.String(input["content"] as JSON?)
        else { return nil }
        return .init(path: path, content: content)
    }

    public var edit: Anthropic.Hook.Tool.Edit? {
        guard name == .edit,
            let path = Path(member: input["file_path"]),
            let change = Anthropic.Hook.Tool.Edit.Change(members: input)
        else { return nil }
        return .init(path: path, change: change)
    }

    public var multiedit: Anthropic.Hook.Tool.Multiedit? {
        guard name == .multiedit,
            let path = Path(member: input["file_path"]),
            let edits = input["edits"].array
        else { return nil }
        let changes = edits.compactMap { Anthropic.Hook.Tool.Edit.Change(members: $0) }
        guard changes.count == edits.count else { return nil }
        return .init(path: path, changes: changes)
    }

    public var notebook: Anthropic.Hook.Tool.Notebook? {
        guard name == .notebook, let path = Path(member: input["notebook_path"]) else { return nil }
        return .init(path: path)
    }
}
