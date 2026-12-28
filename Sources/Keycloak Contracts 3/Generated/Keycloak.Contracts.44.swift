public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleMappings: RoleMappings.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients { get }
            var realm: KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm { get }
            func get(realm: String, orgId: String, groupId: String) async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.RoleMappings: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/{}/groups/group-by-path/{}")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "role-mappings"
    }
}
