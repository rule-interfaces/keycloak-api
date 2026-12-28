public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Roles.Composites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String, roleName: String, targetClientUuid: String) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Composites.Clients: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Roles.Composites.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
        "composites/clients"
        \.targetClientUuid
    }
}
