import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, clientUuid: String, _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/import"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
        public var name: String?
        @Named("allowRemoteResourceManagement")
        public var allowRemoteResourceManagement: Bool?
        @Named("policyEnforcementMode")
        public var policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.PolicyEnforcementMode?
        public var resources: [Keycloak.ResourceRepresentation]?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var scopes: [Keycloak.ScopeRepresentation]?
        @Named("decisionStrategy")
        public var decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.DecisionStrategy?
        @Named("authorizationSchema")
        public var authorizationSchema: Keycloak.AuthorizationSchema?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            name: String? = nil,
            allowRemoteResourceManagement: Bool? = nil,
            policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.PolicyEnforcementMode? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.DecisionStrategy? = nil,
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.PolicyEnforcementMode {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.DecisionStrategy {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create {
    public enum PolicyEnforcementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforcing
        case permissive
        case disabled
        case other(String)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create {
    public enum DecisionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affirmative
        case unanimous
        case consensus
        case other(String)
    }
}
