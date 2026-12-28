public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ScopeMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realm: Realm.Interface, Sendable {
        public protocol Interface {
            var available: KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Available { get }
            var composite: KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Composite { get }
            func list(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, clientUuid: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Realm: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/realm"
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/realm"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}
