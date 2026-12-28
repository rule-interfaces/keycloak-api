public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigDescription: ConfigDescription.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, providerId: String) async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigInfoRepresentation
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.ConfigDescription: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.ConfigDescription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/config-description"
        \.providerId
    }
}
