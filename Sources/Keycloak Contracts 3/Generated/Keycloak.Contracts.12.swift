public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleMappings: RoleMappings.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts3.Realms.Groups.RoleMappings.Clients { get }
            var realm: KeycloakContracts3.Realms.Groups.RoleMappings.Realm { get }
            func get(realm: String, groupId: String) async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation
        }
    }
}

extension KeycloakContracts3.Realms.Groups.RoleMappings: HTTP.Interface {}

extension KeycloakContracts3.Realms.Groups.RoleMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "groups"
        \.groupId
        "role-mappings"
    }
}
