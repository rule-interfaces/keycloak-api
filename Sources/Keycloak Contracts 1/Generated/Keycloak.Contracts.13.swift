import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            var execution: KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution { get }
            var flow: KeycloakContracts1.Realms.Authentication.Flows.Executions.Flow { get }
            func list(realm: String, flowAlias: String) async throws(Keycloak.Failure) -> [Keycloak.AuthenticationExecutionInfoRepresentation]
            func replace(realm: String, flowAlias: String, _ request: KeycloakContracts1.Realms.Authentication.Flows.Executions.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/flows"
        \.flowAlias
        "executions"
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "authentication/flows"
        \.flowAlias
        "executions"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Flows.Executions.Request.Replace.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var requirement: String?
        @Named("displayName")
        public var displayName: String?
        public var alias: String?
        public var description: String?
        @Named("requirementChoices")
        public var requirementChoices: [String]?
        public var configurable: Bool?
        @Named("authenticationFlow")
        public var authenticationFlow: Bool?
        @Named("providerId")
        public var providerId: String?
        @Named("authenticationConfig")
        public var authenticationConfig: String?
        @Named("flowId")
        public var flowId: String?
        public var level: Int32?
        public var index: Int32?
        public var priority: Int32?

        public init(
            id: String? = nil,
            requirement: String? = nil,
            displayName: String? = nil,
            alias: String? = nil,
            description: String? = nil,
            requirementChoices: [String]? = nil,
            configurable: Bool? = nil,
            authenticationFlow: Bool? = nil,
            providerId: String? = nil,
            authenticationConfig: String? = nil,
            flowId: String? = nil,
            level: Int32? = nil,
            index: Int32? = nil,
            priority: Int32? = nil
        ) {
            self.id = id
            self.requirement = requirement
            self.displayName = displayName
            self.alias = alias
            self.description = description
            self.requirementChoices = requirementChoices
            self.configurable = configurable
            self.authenticationFlow = authenticationFlow
            self.providerId = providerId
            self.authenticationConfig = authenticationConfig
            self.flowId = flowId
            self.level = level
            self.index = index
            self.priority = priority
        }
    }
}
