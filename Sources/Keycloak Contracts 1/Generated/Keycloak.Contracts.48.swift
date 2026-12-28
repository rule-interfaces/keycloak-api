public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available { get }
            var composite: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Composite { get }
            func list(realm: String, clientScopeId: String, client: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, clientScopeId: String, client: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, clientScopeId: String, client: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/clients"
        \.client
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/clients"
        \.client
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/clients"
        \.client
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
