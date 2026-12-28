#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router_Multipart
    import Keycloak_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `An uploaded key is shown without its passwords`() {
            let value = KeycloakContracts2.Realms.Clients.Certificates.Request.Upload(file: .init(name: "key.pem", content: []), keystoreFormat: "JKS")
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Request.Upload.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }

        @Test
        func `An uploaded certificate is shown without its passwords`() {
            let value = KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate(file: .init(name: "key.pem", content: []), keystoreFormat: "JKS")
            Self.record("KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }

        @Test
        func `A client to create is shown without its secrets`() {
            let value = KeycloakContracts2.Realms.Clients.Request.Create()
            Self.record("KeycloakContracts2.Realms.Clients.Request.Create.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }

        @Test
        func `A client to replace is shown without its secrets`() {
            let value = KeycloakContracts2.Realms.Clients.Request.Replace()
            Self.record("KeycloakContracts2.Realms.Clients.Request.Replace.customMirror", expected: 5) {
                Benchmark.consume(value.customMirror)
            }
        }
    }
#endif
