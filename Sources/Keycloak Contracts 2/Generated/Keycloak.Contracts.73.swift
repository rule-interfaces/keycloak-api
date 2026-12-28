public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultGroups: DefaultGroups.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
            func add(realm: String, groupId: String) async throws(Keycloak.Failure)
            func delete(realm: String, groupId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.DefaultGroups: HTTP.Interface {}

extension KeycloakContracts2.Realms.DefaultGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "default-groups"
    }
}

extension KeycloakContracts2.Realms.DefaultGroups.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "default-groups"
        \.groupId
    }
}

extension KeycloakContracts2.Realms.DefaultGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "default-groups"
        \.groupId
    }
}
