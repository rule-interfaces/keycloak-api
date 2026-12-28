#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router_Multipart
    import Keycloak_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `An identity provider's certificate is shown without its passwords`() {
            let value = KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create(file: .init(name: "key.pem", content: []), keystoreFormat: "JKS")
            Self.record("KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }
    }
#endif
