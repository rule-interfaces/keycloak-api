public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.RoleMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realm: Realm.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available { get }
            var composite: KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite { get }
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, userId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, userId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/realm"
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
