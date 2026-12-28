public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication.RequiredActions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, alias: String) async throws(Keycloak.Failure) -> Keycloak.RequiredActionConfigRepresentation
            func replace(realm: String, alias: String, _ request: KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, alias: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "config"
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "config"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "authentication/required-actions"
        \.alias
        "config"
    }
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: [String: String]?

        public init(config: [String: String]? = nil) {
            self.config = config
        }
    }
}
