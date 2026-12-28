public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String, scopeId: String) async throws(Keycloak.Failure) -> [Keycloak.PolicyRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        \.scopeId
        "permissions"
    }
}
