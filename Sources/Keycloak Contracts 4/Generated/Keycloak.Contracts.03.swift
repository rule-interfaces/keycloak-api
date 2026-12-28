import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            var metadata: KeycloakContracts4.Realms.Users.Profile.Metadata { get }
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.UPConfig
            func replace(realm: String, _ request: KeycloakContracts4.Realms.Users.Profile.Request.Replace) async throws(Keycloak.Failure) -> Keycloak.UPConfig
        }
    }
}

extension KeycloakContracts4.Realms.Users.Profile: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users/profile"
    }
}

extension KeycloakContracts4.Realms.Users.Profile.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users/profile"
        HTTP.Body.json(KeycloakContracts4.Realms.Users.Profile.Request.Replace.self)
    }
}

extension KeycloakContracts4.Realms.Users.Profile {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var attributes: [Keycloak.UPAttribute]?
        public var groups: [Keycloak.UPGroup]?
        @Named("unmanagedAttributePolicy")
        public var unmanagedAttributePolicy: KeycloakContracts4.Realms.Users.Profile.Request.Replace.UnmanagedAttributePolicy?

        public init(
            attributes: [Keycloak.UPAttribute]? = nil,
            groups: [Keycloak.UPGroup]? = nil,
            unmanagedAttributePolicy: KeycloakContracts4.Realms.Users.Profile.Request.Replace.UnmanagedAttributePolicy? = nil
        ) {
            self.attributes = attributes
            self.groups = groups
            self.unmanagedAttributePolicy = unmanagedAttributePolicy
        }
    }
}

extension KeycloakContracts4.Realms.Users.Profile.Request.Replace.UnmanagedAttributePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "ADMIN_VIEW": .adminView
            case "ADMIN_EDIT": .adminEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .adminView: "ADMIN_VIEW"
        case .adminEdit: "ADMIN_EDIT"
        case .other(let value): value
        }
    }
}

extension KeycloakContracts4.Realms.Users.Profile.Request.Replace {
    public enum UnmanagedAttributePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case adminView
        case adminEdit
        case other(String)
    }
}
