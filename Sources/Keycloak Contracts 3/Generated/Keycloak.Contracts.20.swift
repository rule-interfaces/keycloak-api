public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReloadKeys: ReloadKeys.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> Bool
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "reload-keys"
    }
}
