public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.RoleMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts4.Realms.Users.RoleMappings.Clients.Available { get }
            var composite: KeycloakContracts4.Realms.Users.RoleMappings.Clients.Composite { get }
            func list(realm: String, userId: String, clientId: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, userId: String, clientId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, userId: String, clientId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Clients: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.RoleMappings.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/clients"
        \.clientId
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Clients.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/clients"
        \.clientId
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Clients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/clients"
        \.clientId
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
