import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts4.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsersManagementPermissions: UsersManagementPermissions.Interface, Sendable {
        public protocol Interface {
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
            func replace(realm: String, _ request: KeycloakContracts4.Realms.UsersManagementPermissions.Request.Replace) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference
        }
    }
}

extension KeycloakContracts4.Realms.UsersManagementPermissions: HTTP.Interface {}

extension KeycloakContracts4.Realms.UsersManagementPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users-management-permissions"
    }
}

extension KeycloakContracts4.Realms.UsersManagementPermissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users-management-permissions"
        HTTP.Body.json(KeycloakContracts4.Realms.UsersManagementPermissions.Request.Replace.self)
    }
}

extension KeycloakContracts4.Realms.UsersManagementPermissions {
    public enum Request {}
}

extension KeycloakContracts4.Realms.UsersManagementPermissions.Request {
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
