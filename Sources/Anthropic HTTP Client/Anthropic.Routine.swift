#if HTTPClient
    public import Anthropic_API
    public import IETF_RFC_3986

    extension Anthropic.Routine {
        public static func located(_ address: String) -> (origin: IETF.RFC.`3986`.URI, id: Anthropic.Routine.ID)? {
            guard let slash = address.firstIndex(of: "/"), address[..<slash].last == ":" else { return nil }
            var rest = address[slash...]
            guard rest.hasPrefix("//") else { return nil }
            rest = rest.dropFirst(2)
            guard let end = rest.firstIndex(of: "/"), end != rest.startIndex else { return nil }
            let authority = address[..<end]
            rest = rest[end...]
            let routines = "/v1/claude_code/routines/"
            guard rest.hasPrefix(routines) else { return nil }
            rest = rest.dropFirst(routines.count)
            guard let after = rest.firstIndex(of: "/"), after != rest.startIndex, rest[after...] == "/fire" else { return nil }
            let origin: IETF.RFC.`3986`.URI
            do throws(IETF.RFC.`3986`.Error) {
                origin = try IETF.RFC.`3986`.URI(String(authority))
            } catch {
                return nil
            }
            return (origin, Anthropic.Routine.ID(String(rest[..<after])))
        }
    }
#endif
