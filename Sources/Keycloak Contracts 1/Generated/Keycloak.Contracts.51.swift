public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realm: Realm.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Available { get }
            var composite: KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Composite { get }
            func list(realm: String, clientScopeId: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, clientScopeId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, clientScopeId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/realm"
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "scope-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
