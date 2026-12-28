public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegisterRequiredAction: RegisterRequiredAction.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, _ request: [String: String]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.RegisterRequiredAction: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.RegisterRequiredAction.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/register-required-action"
        HTTP.Body.json([String: String].self)
    }
}
