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
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, _ request: KeycloakContracts1.Realms.Authentication.Config.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, id: String) async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigRepresentation
            func replace(realm: String, id: String, _ request: KeycloakContracts1.Realms.Authentication.Config.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Config: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Config.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/config"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Config.Request.Create.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/config"
        \.id
    }
}

extension KeycloakContracts1.Realms.Authentication.Config.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "authentication/config"
        \.id
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Config.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Config.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "authentication/config"
        \.id
    }
}

extension KeycloakContracts1.Realms.Authentication.Config {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var config: [String: String]?

        public init(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.alias = alias
            self.config = config
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var config: [String: String]?

        public init(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.alias = alias
            self.config = config
        }
    }
}
