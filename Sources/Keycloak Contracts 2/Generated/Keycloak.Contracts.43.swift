public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptionalClientScopes: OptionalClientScopes.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation]
            func add(realm: String, clientUuid: String, clientScopeId: String) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, clientScopeId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.OptionalClientScopes: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.OptionalClientScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "optional-client-scopes"
    }
}

extension KeycloakContracts2.Realms.Clients.OptionalClientScopes.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "optional-client-scopes"
        \.clientScopeId
    }
}

extension KeycloakContracts2.Realms.Clients.OptionalClientScopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "optional-client-scopes"
        \.clientScopeId
    }
}
