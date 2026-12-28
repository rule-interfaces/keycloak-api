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
    public struct Flows: Flows.Interface, Sendable {
        public protocol Interface {
            var executions: KeycloakContracts1.Realms.Authentication.Flows.Executions { get }
            func list(realm: String) async throws(Keycloak.Failure) -> [Keycloak.AuthenticationFlowRepresentation]
            func create(realm: String, _ request: KeycloakContracts1.Realms.Authentication.Flows.Request.Create) async throws(Keycloak.Failure)
            func copy(realm: String, flowAlias: String, _ request: [String: String]) async throws(Keycloak.Failure)
            func get(realm: String, id: String) async throws(Keycloak.Failure) -> Keycloak.AuthenticationFlowRepresentation
            func replace(realm: String, id: String, _ request: KeycloakContracts1.Realms.Authentication.Flows.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Flows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/flows"
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/flows"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Flows.Request.Create.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Copy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/flows"
        \.flowAlias
        "copy"
        HTTP.Body.json([String: String].self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/flows"
        \.id
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "authentication/flows"
        \.id
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Flows.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "authentication/flows"
        \.id
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.Flows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        @Named("topLevel")
        public var topLevel: Bool?
        @Named("builtIn")
        public var builtIn: Bool?
        @Named("authenticationExecutions")
        public var authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]?

        public init(
            id: String? = nil,
            alias: String? = nil,
            description: String? = nil,
            providerId: String? = nil,
            topLevel: Bool? = nil,
            builtIn: Bool? = nil,
            authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]? = nil
        ) {
            self.id = id
            self.alias = alias
            self.description = description
            self.providerId = providerId
            self.topLevel = topLevel
            self.builtIn = builtIn
            self.authenticationExecutions = authenticationExecutions
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var alias: String?
        public var description: String?
        @Named("providerId")
        public var providerId: String?
        @Named("topLevel")
        public var topLevel: Bool?
        @Named("builtIn")
        public var builtIn: Bool?
        @Named("authenticationExecutions")
        public var authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]?

        public init(
            id: String? = nil,
            alias: String? = nil,
            description: String? = nil,
            providerId: String? = nil,
            topLevel: Bool? = nil,
            builtIn: Bool? = nil,
            authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]? = nil
        ) {
            self.id = id
            self.alias = alias
            self.description = description
            self.providerId = providerId
            self.topLevel = topLevel
            self.builtIn = builtIn
            self.authenticationExecutions = authenticationExecutions
        }
    }
}
