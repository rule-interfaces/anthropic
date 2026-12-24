#if (os(macOS) || os(Linux)) && !DEBUG
    import Anthropic_API
    import Benchmark
    import Testing

    extension Allocations {

        @Test
        func `the route of a routine's fire allocates once, and once for each of its two literals`() {
            Self.record("Anthropic.Routines.Fire.route", expected: 3) { Benchmark.consume(Anthropic.Routines.Fire.route) }
        }
    }
#endif
