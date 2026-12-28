public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/realm/available"
    }
}
