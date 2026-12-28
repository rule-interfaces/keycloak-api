public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Composites: Composites.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts3.Realms.Roles.Composites.Clients { get }
            var realm: KeycloakContracts3.Realms.Roles.Composites.Realm { get }
            func list(realm: String, roleName: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, roleName: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, roleName: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Roles.Composites: HTTP.Interface {}

extension KeycloakContracts3.Realms.Roles.Composites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles"
        \.roleName
        "composites"
    }
}

extension KeycloakContracts3.Realms.Roles.Composites.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "roles"
        \.roleName
        "composites"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts3.Realms.Roles.Composites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "roles"
        \.roleName
        "composites"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
