#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Keycloak
    import Keycloak_HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Client with an access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://id.example.com")
            let token: Keycloak.Token = "token"
            Self.record("Keycloak.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Keycloak.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
