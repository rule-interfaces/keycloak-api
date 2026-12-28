public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication.Executions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, executionId: String, _ request: KeycloakContracts1.Realms.Authentication.Executions.Config.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, executionId: String, id: String) async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigRepresentation
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.Config: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Executions.Config.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
        "config"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Executions.Config.Request.Create.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
        "config"
        \.id
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.Config {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.Executions.Config.Request {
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
