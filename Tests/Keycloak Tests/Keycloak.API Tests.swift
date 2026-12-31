import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Keycloak
import Keycloak_Test_Support
import Testing

@Suite struct `Keycloak.API Tests` {}

extension `Keycloak.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String = "",
        expecting reference: Swift.String? = nil
    ) -> Keycloak.Path {
        Keycloak.Path(
            Keycloak.API(sending: { request in
                if let reference { #expect(request.target.reference == reference) }
                return HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a token made from a string is written as that string`() {
        let text = Swift.String(repeating: "t", count: 3)

        #expect(Keycloak.Token(text).description == text)
    }

    @Test
    func `a user is read, and created without the fields that are absent`() async throws {
        let keycloak = Self.answering(.ok, #"{"id":"1","username":"alice","emailVerified":true}"#, expecting: "/admin/realms/master/users/1")
        let user = try await keycloak.realm("master").user("1").get()
        #expect(user.username == "alice")
        #expect(user.emailVerified == true)

        let call = Keycloak.API.Call.realms(.users(.create(.init(realm: "master", .init(username: "bob")))))
        let sent = try Keycloak.API.router.request(for: call)
        #expect(sent.method == .post)
        #expect(sent.target.reference == "/admin/realms/master/users")
        #expect(Self.text(sent.content) == #"{"username":"bob"}"#)
    }

    @Test
    func `the policies of a realm are replaced, which answers without content`() async throws {
        let keycloak = Self.answering(.noContent, expecting: "/admin/realms/master/client-policies/policies")
        try await keycloak.realm("master").clientPolicies.policies.replace()
    }

    @Test
    func `the workflows are read as a list`() async throws {
        let keycloak = Self.answering(.ok, #"[{"name":"one"},{"name":"two"}]"#)
        let workflows = try await keycloak.realm("master").workflows.list()
        #expect(workflows.map(\.name) == ["one", "two"])
    }

    @Test
    func `a localization text is sent and read as plain text`() async throws {
        let keycloak = Self.answering(.ok, "Hallo")
        #expect(try await keycloak.realm("master").localization("nl", "greeting").get() == "Hallo")
    }

    @Test
    func `a client description is sent as it is written`() async throws {
        let call = Keycloak.API.Call.realms(.clientDescriptionConverter(.init(realm: "master", #"{"client_id":"a"}"#)))
        let sent = try Keycloak.API.router.request(for: call)
        #expect(Self.text(sent.content) == #"{"client_id":"a"}"#)
        #expect(sent.headers[.contentType].map(\.text) == ["text/plain"])
    }

    @Test
    func `a certificate is uploaded as a form with its file`() async throws {
        let keycloak = Keycloak.Path(
            Keycloak.API(sending: { request in
                let content = Self.text(request.content)
                #expect(request.target.reference == "/admin/realms/master/clients/c/certificates/jwt.credential/upload-certificate")
                #expect(request.headers[.contentType].map(\.text).first?.hasPrefix("multipart/form-data; boundary=") == true)
                #expect(content.contains(#"name="keystoreFormat""#))
                #expect(content.contains(#"filename="key.pem""#))
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            })
        )
        _ = try await keycloak.realm("master").client("c").certificate("jwt.credential").uploadCertificate(
            file: .init(name: "key.pem", content: "PEM".utf8.map(Byte.init(bitPattern:))),
            keystoreFormat: "Certificate PEM"
        )
    }

    @Test
    func `a secret does not show when its value is printed`() async throws {
        let keycloak = Self.answering(.ok, #"{"type":"secret","value":"hush"}"#)
        let secret = try await keycloak.realm("master").client("c").clientSecret.get()
        #expect(secret.value == "hush")
        #expect(!Swift::String(describing: secret).contains("hush"))
    }

    @Test(
        arguments: [
            (#"{"error":"unknown_error","error_description":"For more on this error consult the server log."}"#, "unknown_error", "For more on this error consult the server log."),
            (#"{"errorMessage":"User exists with same username"}"#, nil, "User exists with same username"),
            (#"{"error":"HTTP 401 Unauthorized"}"#, "HTTP 401 Unauthorized", nil),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Keycloak's code and words, and the reply itself`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let keycloak = Self.answering(.conflict, body)
        let content = body.utf8.map(Byte.init(bitPattern:))

        await #expect(throws: Keycloak.Failure.refused(.conflict, code: code, reason: reason, content: content)) {
            _ = try await keycloak.realm("master").users.create(username: "alice")
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Keycloak.Failure.refused(.badRequest, code: "invalid_request", reason: "no token", content: [])
        var response = HTTP.Router.Response(status: .ok)
        try Keycloak.Failure.refusal.serialize(failure, into: &response)
        let content = response.content ?? []

        #expect(try Keycloak.Failure.refusal.parse(&response) == .refused(.badRequest, code: "invalid_request", reason: "no token", content: content))
    }

    @Test(arguments: [
        (Keycloak.API.Call.realms(.list(.init(.init()))), "/admin/realms"),
        (Keycloak.API.Call.realms(.users(.get(.init(realm: "r", userId: "u", .init())))), "/admin/realms/r/users/u"),
        (Keycloak.API.Call.realms(.users(.count(.get(.init(realm: "r", .init()))))), "/admin/realms/r/users/count"),
    ])
    func `calls with similar addresses are each read back`(call: Keycloak.API.Call, reference: Swift.String) throws {
        #expect(try Keycloak.API.router.request(for: call).target.reference == reference)
        #expect(try Keycloak.API.Laws.reads(call))
    }
}
