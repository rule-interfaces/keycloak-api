public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication.RequiredActions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigDescription: ConfigDescription.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> Keycloak.RequiredActionConfigInfoRepresentation
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "config-description"
    }
}
