import Anthropic_Hook
import Testing

@Suite
struct `Anthropic.Hook.Output Tests` {
    @Test
    func `a permission before a call is printed with its reason and context`() throws {
        let output = Anthropic.Hook.Output(
            specific: .preToolUse(
                .init(.allow, reason: "My reason here"),
                context: "Current environment: production. Proceed with caution."
            )
        )
        let expected = try JSON.parse(
            #"""
            {
              "hookSpecificOutput": {
                "hookEventName": "PreToolUse",
                "permissionDecision": "allow",
                "permissionDecisionReason": "My reason here",
                "additionalContext": "Current environment: production. Proceed with caution."
              }
            }
            """#
        )
        #expect(output.json == expected)
    }

    @Test
    func `context after a call is printed`() {
        let output = Anthropic.Hook.Output(
            specific: .postToolUse(context: "This file is generated. Edit src/schema.ts and run `bun generate` instead.")
        )
        #expect(
            output.json.serialize()
                == #"{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"This file is generated. Edit src/schema.ts and run `bun generate` instead."}}"#
        )
    }

    @Test
    func `a message alone and an empty answer are printed`() {
        #expect(Anthropic.Hook.Output(message: "held").json.serialize() == #"{"systemMessage":"held"}"#)
        #expect(Anthropic.Hook.Output().json.serialize() == "{}")
    }

    @Test
    func `context at a session's start names its event`() {
        let output = Anthropic.Hook.Output(specific: .sessionStart(context: "Current branch: main"))
        #expect(output.specific?.event == .sessionStart)
        #expect(output.json["hookSpecificOutput"]["additionalContext"] == "Current branch: main")
    }
}
