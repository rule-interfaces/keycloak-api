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
}
