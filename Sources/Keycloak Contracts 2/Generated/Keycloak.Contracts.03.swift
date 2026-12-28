public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> [Keycloak.PolicyProviderRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/permission/providers"
    }
}
