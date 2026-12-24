#if HTTPClient
    public import Anthropic_API
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110

    extension Anthropic {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.anthropic.com") }

        static var version: IETF.RFC.`9110`.Field.Value { .init(unchecked: "2023-06-01") }

        static var beta: IETF.RFC.`9110`.Field.Value { .init(unchecked: "experimental-cc-routine-2026-04-01") }

        public static func client(
            token: String,
            over client: HTTP.Client,
            at origin: IETF.RFC.`3986`.URI = Anthropic.origin
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return
                try client
                .origin(origin)
                .bearer(bearer)
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "anthropic-version"), value: version))
                .header(IETF.RFC.`9110`.Field(name: .init(unchecked: "anthropic-beta"), value: beta))
        }
    }
#endif
