public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, providerId: String) async throws(Keycloak.Failure) -> JSON
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Providers: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/providers"
        \.providerId
    }
}
