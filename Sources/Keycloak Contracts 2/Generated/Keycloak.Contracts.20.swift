import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceServer: ResourceServer.Interface, Sendable {
        public protocol Interface {
            var `import`: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import { get }
            var permission: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission { get }
            var policy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy { get }
            var resource: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource { get }
            var scope: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope { get }
            var settings: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Settings { get }
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.ResourceServerRepresentation
            func replace(realm: String, clientUuid: String, _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server"
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
        public var name: String?
        @Named("allowRemoteResourceManagement")
        public var allowRemoteResourceManagement: Bool?
        @Named("policyEnforcementMode")
        public var policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.PolicyEnforcementMode?
        public var resources: [Keycloak.ResourceRepresentation]?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var scopes: [Keycloak.ScopeRepresentation]?
        @Named("decisionStrategy")
        public var decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.DecisionStrategy?
        @Named("authorizationSchema")
        public var authorizationSchema: Keycloak.AuthorizationSchema?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            name: String? = nil,
            allowRemoteResourceManagement: Bool? = nil,
            policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.PolicyEnforcementMode? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.DecisionStrategy? = nil,
            authorizationSchema: Keycloak.AuthorizationSchema? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.allowRemoteResourceManagement = allowRemoteResourceManagement
            self.policyEnforcementMode = policyEnforcementMode
            self.resources = resources
            self.policies = policies
            self.scopes = scopes
            self.decisionStrategy = decisionStrategy
            self.authorizationSchema = authorizationSchema
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.PolicyEnforcementMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENFORCING": .enforcing
            case "PERMISSIVE": .permissive
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforcing: "ENFORCING"
        case .permissive: "PERMISSIVE"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.DecisionStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AFFIRMATIVE": .affirmative
            case "UNANIMOUS": .unanimous
            case "CONSENSUS": .consensus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .affirmative: "AFFIRMATIVE"
        case .unanimous: "UNANIMOUS"
        case .consensus: "CONSENSUS"
        case .other(let value): value
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace {
    public enum PolicyEnforcementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforcing
        case permissive
        case disabled
        case other(String)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace {
    public enum DecisionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affirmative
        case unanimous
        case consensus
        case other(String)
    }
}
