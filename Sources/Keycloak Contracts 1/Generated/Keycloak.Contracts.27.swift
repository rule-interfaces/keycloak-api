public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientRegistrationPolicy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.ComponentTypeRepresentation]
        }
    }
}

extension KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-registration-policy/providers"
    }
}
