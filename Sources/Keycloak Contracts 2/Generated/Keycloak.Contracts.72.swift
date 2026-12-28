public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultDefaultClientScopes: DefaultDefaultClientScopes.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation]
            func add(realm: String, clientScopeId: String) async throws(Keycloak.Failure)
            func delete(realm: String, clientScopeId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.DefaultDefaultClientScopes: HTTP.Interface {}

extension KeycloakContracts2.Realms.DefaultDefaultClientScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "default-default-client-scopes"
    }
}

extension KeycloakContracts2.Realms.DefaultDefaultClientScopes.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "default-default-client-scopes"
        \.clientScopeId
    }
}

extension KeycloakContracts2.Realms.DefaultDefaultClientScopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "default-default-client-scopes"
        \.clientScopeId
    }
}
