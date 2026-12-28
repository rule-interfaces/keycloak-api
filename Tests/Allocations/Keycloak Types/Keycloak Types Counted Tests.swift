#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Keycloak_Types
    import Testing

    extension Allocations {
        @Test
        func `A client is shown without its secrets`() {
            let value = Keycloak.ClientRepresentation(secret: "secret")
            Self.record("Keycloak.ClientRepresentation.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }
    }
#endif
