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
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            var config: KeycloakContracts1.Realms.Authentication.Executions.Config { get }
            func create(realm: String, _ request: KeycloakContracts1.Realms.Authentication.Executions.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, executionId: String) async throws(Keycloak.Failure) -> Keycloak.AuthenticationExecutionRepresentation
            func delete(realm: String, executionId: String) async throws(Keycloak.Failure)
            func lowerPriority(realm: String, executionId: String) async throws(Keycloak.Failure)
            func raisePriority(realm: String, executionId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Executions.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/executions"
        HTTP.Body.json(KeycloakContracts1.Realms.Authentication.Executions.Request.Create.self)
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.LowerPriority: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
        "lower-priority"
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions.RaisePriority: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/executions"
        \.executionId
        "raise-priority"
    }
}

extension KeycloakContracts1.Realms.Authentication.Executions {
    public enum Request {}
}

extension KeycloakContracts1.Realms.Authentication.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("authenticatorConfig")
        public var authenticatorConfig: String?
        public var authenticator: String?
        @Named("authenticatorFlow")
        public var authenticatorFlow: Bool?
        public var requirement: String?
        public var priority: Int32?
        @Named("autheticatorFlow")
        public var autheticatorFlow: Bool?
        public var id: String?
        @Named("flowId")
        public var flowId: String?
        @Named("parentFlow")
        public var parentFlow: String?

        public init(
            authenticatorConfig: String? = nil,
            authenticator: String? = nil,
            authenticatorFlow: Bool? = nil,
            requirement: String? = nil,
            priority: Int32? = nil,
            autheticatorFlow: Bool? = nil,
            id: String? = nil,
            flowId: String? = nil,
            parentFlow: String? = nil
        ) {
            self.authenticatorConfig = authenticatorConfig
            self.authenticator = authenticator
            self.authenticatorFlow = authenticatorFlow
            self.requirement = requirement
            self.priority = priority
            self.autheticatorFlow = autheticatorFlow
            self.id = id
            self.flowId = flowId
            self.parentFlow = parentFlow
        }
    }
}
