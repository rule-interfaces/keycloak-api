public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnregisteredRequiredActions: UnregisteredRequiredActions.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [[String: String]]
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/unregistered-required-actions"
    }
}
