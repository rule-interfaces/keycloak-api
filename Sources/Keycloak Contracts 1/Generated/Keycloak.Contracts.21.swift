import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RequiredActions: RequiredActions.Interface, Sendable {
        public protocol Interface {
            var config: KeycloakContracts1.Realms.Authentication.RequiredActions.Config { get }
            var configDescription: KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription { get }
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.RequiredActionProviderRepresentation]
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> Keycloak.RequiredActionProviderRepresentation
            func replace(realm: String, alias: String, _ request: KeycloakContracts1.Realms.Authentication.RequiredActions.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, alias: String) async throws(Keycloak.Failure)
            func lowerPriority(realm: String, alias: String) async throws(Keycloak.Failure)
            func raisePriority(realm: String, alias: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/required-actions"
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.RequiredActions.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.LowerPriority: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "lower-priority"
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.RaisePriority: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "raise-priority"
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        public var enabled: Bool?
        @Named("defaultAction")
        public var defaultAction: Bool?
        public var priority: Int32?
        public var config: [String: String]?

        public init(alias: String? = nil, name: String? = nil, providerId: String? = nil, enabled: Bool? = nil, defaultAction: Bool? = nil, priority: Int32? = nil, config: [String: String]? = nil) {
            self.alias = alias
            self.name = name
            self.providerId = providerId
            self.enabled = enabled
            self.defaultAction = defaultAction
            self.priority = priority
            self.config = config
        }
    }
}
