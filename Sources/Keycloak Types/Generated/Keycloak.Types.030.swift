import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("clientId")
        public var clientId: String?
        public var name: String?
        @Named("allowRemoteResourceManagement")
        public var allowRemoteResourceManagement: Bool?
        @Named("policyEnforcementMode")
        public var policyEnforcementMode: Keycloak.ResourceServerRepresentation.PolicyEnforcementMode?
        public var resources: [Keycloak.ResourceRepresentation]?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var scopes: [Keycloak.ScopeRepresentation]?
        @Named("decisionStrategy")
        public var decisionStrategy: Keycloak.ResourceServerRepresentation.DecisionStrategy?
        @Named("authorizationSchema")
        public var authorizationSchema: Keycloak.AuthorizationSchema?

        public init(
            id: String? = nil,
            clientId: String? = nil,
            name: String? = nil,
            allowRemoteResourceManagement: Bool? = nil,
            policyEnforcementMode: Keycloak.ResourceServerRepresentation.PolicyEnforcementMode? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            decisionStrategy: Keycloak.ResourceServerRepresentation.DecisionStrategy? = nil,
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

extension Keycloak.ResourceServerRepresentation.PolicyEnforcementMode {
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

extension Keycloak.ResourceServerRepresentation.DecisionStrategy {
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

extension Keycloak.ResourceServerRepresentation {
    public enum PolicyEnforcementMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforcing
        case permissive
        case disabled
        case other(String)
    }
}

extension Keycloak.ResourceServerRepresentation {
    public enum DecisionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affirmative
        case unanimous
        case consensus
        case other(String)
    }
}
