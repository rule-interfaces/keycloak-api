import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Roles.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String, roleName: String) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
            func replace(
                realm: String,
                clientUuid: String,
                roleName: String,
                _ request: KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Request.Replace
            ) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Management.Permissions: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
        "management/permissions"
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
        "management/permissions"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Management.Permissions {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Request {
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
