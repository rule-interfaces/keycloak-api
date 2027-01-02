import HTTP_Router
import Keycloak
import Keycloak_Test_Support
import Testing

@Suite struct `Keycloak.API.Laws Tests` {}

extension `Keycloak.API.Laws Tests` {
    @Test
    func `a call is read back from the request it writes`() throws {
        #expect(try Keycloak.API.Laws.reads(.realms(.users(.list(.init(realm: "master", .init()))))))
    }

    @Test
    func `a call type is named and the call is made through the public import`() async throws {
        let call: Keycloak.API.Call = .realms(.users(.count(.get(.init(realm: "master", .init())))))
        let api = Keycloak.API(sending: { request in
            #expect(request.target.reference == "/admin/realms/master/users/count")
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte](utf8: "7"))
        })

        #expect(try Keycloak.API.Laws.reads(call))
        #expect(try await Keycloak.Path(api).realm("master").users.count.get() == 7)
    }
}

extension `Keycloak.API.Laws Tests` {
    @Test
    func `a call of each nested interface is read back by its own router`() throws {
        #expect(try Keycloak.API.Realms.Laws.reads(.users(.count(.get(.init(realm: "master", .init()))))))
    }
}
