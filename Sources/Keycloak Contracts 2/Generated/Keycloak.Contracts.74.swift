public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultOptionalClientScopes: DefaultOptionalClientScopes.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation]
            func add(realm: String, clientScopeId: String) async throws(Keycloak.Failure)
            func delete(realm: String, clientScopeId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.DefaultOptionalClientScopes: HTTP.Interface {}

extension KeycloakContracts2.Realms.DefaultOptionalClientScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "default-optional-client-scopes"
    }
}

extension KeycloakContracts2.Realms.DefaultOptionalClientScopes.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "default-optional-client-scopes"
        \.clientScopeId
    }
}

extension KeycloakContracts2.Realms.DefaultOptionalClientScopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "default-optional-client-scopes"
        \.clientScopeId
    }
}
