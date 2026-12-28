public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ScopeMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Available { get }
            var composite: KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite { get }
            func list(realm: String, clientUuid: String, client: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, clientUuid: String, client: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, client: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/clients"
        \.client
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/clients"
        \.client
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/clients"
        \.client
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
