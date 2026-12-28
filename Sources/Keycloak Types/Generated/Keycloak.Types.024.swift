import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var type: String?
        public var policies: [String]?
        public var resources: [String]?
        public var scopes: [String]?
        public var logic: Keycloak.PolicyRepresentation.Logic?
        @Named("decisionStrategy")
        public var decisionStrategy: Keycloak.PolicyRepresentation.DecisionStrategy?
        public var owner: String?
        @Named("resourceType")
        public var resourceType: String?
        @Named("resourcesData")
        public var resourcesData: [Keycloak.ResourceRepresentation]?
        @Named("scopesData")
        public var scopesData: [Keycloak.ScopeRepresentation]?
        public var config: [String: String]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            type: String? = nil,
            policies: [String]? = nil,
            resources: [String]? = nil,
            scopes: [String]? = nil,
            logic: Keycloak.PolicyRepresentation.Logic? = nil,
            decisionStrategy: Keycloak.PolicyRepresentation.DecisionStrategy? = nil,
            owner: String? = nil,
            resourceType: String? = nil,
            resourcesData: [Keycloak.ResourceRepresentation]? = nil,
            scopesData: [Keycloak.ScopeRepresentation]? = nil,
            config: [String: String]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.type = type
            self.policies = policies
            self.resources = resources
            self.scopes = scopes
            self.logic = logic
            self.decisionStrategy = decisionStrategy
            self.owner = owner
            self.resourceType = resourceType
            self.resourcesData = resourcesData
            self.scopesData = scopesData
            self.config = config
        }
    }
}

extension Keycloak.PolicyRepresentation.Logic {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .other(let value): value
        }
    }
}

extension Keycloak.PolicyRepresentation.DecisionStrategy {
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

extension Keycloak.PolicyRepresentation {
    public enum Logic: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case positive
        case negative
        case other(String)
    }
}

extension Keycloak.PolicyRepresentation {
    public enum DecisionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case affirmative
        case unanimous
        case consensus
        case other(String)
    }
}
