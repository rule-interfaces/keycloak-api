public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DisableCredentialTypes: DisableCredentialTypes.Interface, Sendable {
        public protocol Interface {
            func disable(realm: String, userId: String, _ request: [String]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.DisableCredentialTypes: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.DisableCredentialTypes.Disable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "disable-credential-types"
        HTTP.Body.json([String].self)
    }
}
