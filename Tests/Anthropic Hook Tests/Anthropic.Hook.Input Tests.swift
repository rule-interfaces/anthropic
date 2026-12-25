import Anthropic_Hook
import Testing

@Suite
struct `Anthropic.Hook.Input Tests` {
    @Test
    func `a Bash call before it runs gives its common members and command`() throws {
        let input = try Anthropic.Hook.Input(
            #"""
            {
              "session_id": "abc123",
              "prompt_id": "550e8400-e29b-41d4-a716-446655440000",
              "transcript_path": "/home/user/.claude/projects/.../transcript.jsonl",
              "cwd": "/home/user/my-project",
              "scratchpad_dir": "/tmp/claude-1000/-home-user-my-project/abc123/scratchpad",
              "permission_mode": "default",
              "hook_event_name": "PreToolUse",
              "tool_name": "Bash",
              "tool_input": {
                "command": "npm test",
                "description": "Run test suite",
                "timeout": 120000,
                "run_in_background": false
              },
              "tool_use_id": "toolu_01ABC123..."
            }
            """#
        )
        #expect(input.session == "abc123")
        #expect(input.transcript == "/home/user/.claude/projects/.../transcript.jsonl")
        #expect(input.directory == "/home/user/my-project")
        #expect(input.mode == .default)
        #expect(input.agent == nil)
        #expect(input.event.name == .preToolUse)
        guard case .preToolUse(let call) = input.event else {
            Issue.record("expected a call before it runs")
            return
        }
        #expect(call.id == "toolu_01ABC123...")
        #expect(call.bash == .init(command: "npm test"))
        #expect(call.write == nil)
        #expect(call.input["timeout"] == 120000)
        #expect(input.members["prompt_id"] == "550e8400-e29b-41d4-a716-446655440000")
    }

    @Test
    func `a Write call after it ran gives its input and response`() throws {
        let input = try Anthropic.Hook.Input(
            #"""
            {
              "session_id": "abc123",
              "transcript_path": "/Users/.../.claude/projects/.../00893aaf-19fa-41d2-8238-13269b9b3ca0.jsonl",
              "cwd": "/Users/...",
              "permission_mode": "default",
              "hook_event_name": "PostToolUse",
              "tool_name": "Write",
              "tool_input": { "file_path": "/path/to/file.txt", "content": "file content" },
              "tool_response": { "filePath": "/path/to/file.txt", "type": "create" },
              "tool_use_id": "toolu_01ABC123...",
              "duration_ms": 12
            }
            """#
        )
        guard case .postToolUse(let call, let response) = input.event else {
            Issue.record("expected a call after it ran")
            return
        }
        #expect(call.write == .init(path: "/path/to/file.txt", content: "file content"))
        #expect(response["type"] == "create")
    }

    @Test
    func `a resumed session gives its source`() throws {
        let input = try Anthropic.Hook.Input(
            #"""
            {
              "session_id": "abc123",
              "transcript_path": "/Users/.../.claude/projects/.../00893aaf-19fa-41d2-8238-13269b9b3ca0.jsonl",
              "cwd": "/Users/...",
              "hook_event_name": "SessionStart",
              "source": "resume",
              "model": "claude-opus-5",
              "seconds_since_last_response": 5400,
              "context_tokens": 182340,
              "prompt_cache_likely_expired": true,
              "estimated_cache_write_usd": 1.1396
            }
            """#
        )
        #expect(input.event == .sessionStart(.resume))
        #expect(input.mode == nil)
    }

    @Test
    func `a finished compaction gives its trigger and summary`() throws {
        let input = try Anthropic.Hook.Input(
            #"""
            {
              "session_id": "abc123",
              "transcript_path": "/Users/.../.claude/projects/.../00893aaf-19fa-41d2-8238-13269b9b3ca0.jsonl",
              "cwd": "/Users/...",
              "hook_event_name": "PostCompact",
              "trigger": "manual",
              "compact_summary": "Summary of the compacted conversation..."
            }
            """#
        )
        #expect(input.event == .postCompact(.init(trigger: .manual, summary: "Summary of the compacted conversation...")))
    }

    @Test
    func `a subagent's call names the agent`() throws {
        let input = try Anthropic.Hook.Input(
            #"{"hook_event_name": "Stop", "agent_id": "a1", "agent_type": "Explore"}"#
        )
        #expect(input.agent == .init(id: "a1", kind: "Explore"))
        #expect(input.event == .other("Stop"))
    }

    @Test
    func `Edit, MultiEdit and NotebookEdit calls are read by their own readers`() {
        let edit = Anthropic.Hook.Tool.Call(
            name: .edit,
            input: ["file_path": "/f", "old_string": "a", "new_string": "b", "replace_all": false]
        )
        let multiedit = Anthropic.Hook.Tool.Call(
            name: .multiedit,
            input: ["file_path": "/f", "edits": [["old_string": "a", "new_string": "b"]]]
        )
        let notebook = Anthropic.Hook.Tool.Call(name: .notebook, input: ["notebook_path": "/n.ipynb"])
        #expect(edit.edit == .init(path: "/f", change: .init(old: "a", new: "b")))
        #expect(multiedit.multiedit == .init(path: "/f", changes: [.init(old: "a", new: "b")]))
        #expect(notebook.notebook == .init(path: "/n.ipynb"))
        #expect(edit.multiedit == nil)
    }

    @Test
    func `a reader gives nothing when a member is missing or of another type`() {
        let call = Anthropic.Hook.Tool.Call(name: .bash, input: ["command": 1])
        let edits = Anthropic.Hook.Tool.Call(
            name: .multiedit,
            input: ["file_path": "/f", "edits": [["old_string": "a"]]]
        )
        #expect(call.bash == nil)
        #expect(edits.multiedit == nil)
    }

    @Test(arguments: ["[]", "1", #""text""#, "null", "true"])
    func `a payload that is no object is refused`(text: String) {
        #expect(throws: Anthropic.Hook.Input.Error.object) { try Anthropic.Hook.Input(text) }
    }

    @Test
    func `a payload nested to the depth bound is read`() throws {
        let open = String(repeating: "[", count: 63)
        let close = String(repeating: "]", count: 63)
        let input = try Anthropic.Hook.Input(#"{"hook_event_name": "Stop", "deep": \#(open)\#(close)}"#)
        #expect(input.event == .other("Stop"))
    }

    @Test(arguments: ["", "{", "not json", "{}}", String(repeating: "[", count: 100_000)])
    func `a payload that is no JSON is refused`(text: String) {
        #expect {
            try Anthropic.Hook.Input(text)
        } throws: { error in
            guard case .syntax = error as? Anthropic.Hook.Input.Error else { return false }
            return true
        }
    }

    @Test(
        arguments: [
            ("{}", "hook_event_name"),
            (#"{"hook_event_name": "PreToolUse"}"#, "tool_name"),
            (#"{"hook_event_name": "PreToolUse", "tool_name": "Bash"}"#, "tool_input"),
            (#"{"hook_event_name": "PostToolUse", "tool_name": "Bash", "tool_input": {}}"#, "tool_response"),
            (#"{"hook_event_name": "SessionStart"}"#, "source"),
            (#"{"hook_event_name": "PostCompact"}"#, "trigger"),
        ]
    )
    func `a payload without a member its event needs is refused`(text: String, member: String) {
        #expect(throws: Anthropic.Hook.Input.Error.missing(member)) { try Anthropic.Hook.Input(text) }
    }

    @Test(
        arguments: [
            ("plan", Anthropic.Hook.Permission.Mode.plan),
            ("acceptEdits", .acceptEdits),
            ("auto", .auto),
            ("dontAsk", .dontAsk),
            ("bypassPermissions", .bypassPermissions),
        ]
    )
    func `a documented permission mode is read and written as its text`(
        text: String,
        mode: Anthropic.Hook.Permission.Mode
    ) throws {
        let input = try Anthropic.Hook.Input(#"{"hook_event_name": "Stop", "permission_mode": "\#(text)"}"#)
        #expect(input.mode == mode)
        #expect(input.mode?.rawValue == text)
    }

    @Test(
        arguments: [
            ("startup", Anthropic.Hook.Session.Source.startup),
            ("clear", .clear),
            ("compact", .compact),
            ("fork", .fork),
        ]
    )
    func `a documented session source is read and written as its text`(
        text: String,
        source: Anthropic.Hook.Session.Source
    ) throws {
        let input = try Anthropic.Hook.Input(#"{"hook_event_name": "SessionStart", "source": "\#(text)"}"#)
        guard case .sessionStart(let read) = input.event else {
            Issue.record("expected a session start")
            return
        }
        #expect(read == source)
        #expect(read.rawValue == text)
    }

    @Test(arguments: [("auto", Anthropic.Hook.Compaction.Trigger.auto)])
    func `a documented compaction trigger is read and written as its text`(
        text: String,
        trigger: Anthropic.Hook.Compaction.Trigger
    ) throws {
        let input = try Anthropic.Hook.Input(#"{"hook_event_name": "PostCompact", "trigger": "\#(text)"}"#)
        guard case .postCompact(let compaction) = input.event else {
            Issue.record("expected a finished compaction")
            return
        }
        #expect(compaction.trigger == trigger)
        #expect(compaction.trigger.rawValue == text)
    }
}
