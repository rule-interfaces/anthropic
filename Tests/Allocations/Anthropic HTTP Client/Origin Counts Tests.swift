#if (os(macOS) || os(Linux)) && !DEBUG
    import Anthropic_API
    import Anthropic_HTTP_Client
    import Benchmark
    import Testing

    extension Allocations {

        @Test
        func `the origin allocates for the URI's shared storage`() {
            Self.record("Anthropic.origin", expected: 2) { Benchmark.consume(Anthropic.origin) }
        }
    }
#endif
