import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms.RolesById.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, roleId: String) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
            func replace(
                realm: String,
                roleId: String,
                _ request: KeycloakContracts3.Realms.RolesById.Management.Permissions.Request.Replace
            ) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
        }
    }
}

extension KeycloakContracts3.Realms.RolesById.Management.Permissions: HTTP.Interface {}

extension KeycloakContracts3.Realms.RolesById.Management.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "management/permissions"
    }
}

extension KeycloakContracts3.Realms.RolesById.Management.Permissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "management/permissions"
        HTTP.Body.json(KeycloakContracts3.Realms.RolesById.Management.Permissions.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.RolesById.Management.Permissions {
    public enum Request {}
}

extension KeycloakContracts3.Realms.RolesById.Management.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var resource: String?
        @Named("scopePermissions")
        public var scopePermissions: [String: String]?

        public init(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) {
            self.enabled = enabled
            self.resource = resource
            self.scopePermissions = scopePermissions
        }
    }
}
