#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Keycloak
    import Keycloak_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Keycloak Tests` {}

    extension `Keycloak Tests` {
        final class Network: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            private let asked = Mutex<[HTTP.Router.Request]>([])
        }
    }

    extension `Keycloak Tests`.Network {
        func client(answering body: Swift.String, status: IETF.RFC.`9110`.Status = .ok) -> HTTP.Client {
            HTTP.Client.answered { request in
                self.asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            }
        }

        var requests: [HTTP.Router.Request] { asked.withLock { $0 } }
    }

    extension `Keycloak Tests` {
        @Test
        func `a client sends a whole request with the access token`() async throws {
            let network = Network()
            let origin = try IETF.RFC.`3986`.URI("https://id.example.com")
            let client = try Keycloak.client(at: origin, token: "eyJhbGciOiJSUzI1NiJ9", over: network.client(answering: "[]"))
            _ = try await Keycloak.Path(Keycloak.API(over: client)).realm("master").users.list(max: 5, search: "alice")
            let request = try #require(network.requests.first)

            #expect(request.method == .get)
            #expect(request.target.reference == "https://id.example.com/admin/realms/master/users?max=5&search=alice")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer eyJhbGciOiJSUzI1NiJ9"])
        }

        @Test
        func `a client sends a new user as a whole request`() async throws {
            let network = Network()
            let origin = try IETF.RFC.`3986`.URI("https://id.example.com")
            let client = try Keycloak.client(at: origin, token: "eyJhbGciOiJSUzI1NiJ9", over: network.client(answering: "", status: .created))
            try await Keycloak.Path(Keycloak.API(over: client)).realm("master").users.create(username: "alice")
            let request = try #require(network.requests.first)

            #expect(request.method == .post)
            #expect(request.target.reference == "https://id.example.com/admin/realms/master/users")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer eyJhbGciOiJSUzI1NiJ9"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"username":"alice"}"#)
        }
    }
#endif
