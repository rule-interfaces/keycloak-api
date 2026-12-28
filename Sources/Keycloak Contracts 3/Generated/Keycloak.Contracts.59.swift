public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.RolesById.Composites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realm: Realm.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, roleId: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts3.Realms.RolesById.Composites.Realm: HTTP.Interface {}

extension KeycloakContracts3.Realms.RolesById.Composites.Realm.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "composites/realm"
    }
}
