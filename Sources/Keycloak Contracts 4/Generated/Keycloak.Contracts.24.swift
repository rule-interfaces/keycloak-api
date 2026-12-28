public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleMappings: RoleMappings.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts4.Realms.Users.RoleMappings.Clients { get }
            var realm: KeycloakContracts4.Realms.Users.RoleMappings.Realm { get }
            func get(realm: String, userId: String) async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation
        }
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.RoleMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings"
    }
}
