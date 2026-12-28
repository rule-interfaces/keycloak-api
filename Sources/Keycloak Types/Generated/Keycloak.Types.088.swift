import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluationResultRepresentation: Hashable, Sendable, JSON.Coded {
        public var resource: Keycloak.ResourceRepresentation?
        public var scopes: [Keycloak.ScopeRepresentation]?
        public var policies: [Keycloak.PolicyResultRepresentation]?
        public var status: Keycloak.EvaluationResultRepresentation.Status?
        @Named("allowedScopes")
        public var allowedScopes: [Keycloak.ScopeRepresentation]?
        @Named("deniedScopes")
        public var deniedScopes: [Keycloak.ScopeRepresentation]?

        public init(
            resource: Keycloak.ResourceRepresentation? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            policies: [Keycloak.PolicyResultRepresentation]? = nil,
            status: Keycloak.EvaluationResultRepresentation.Status? = nil,
            allowedScopes: [Keycloak.ScopeRepresentation]? = nil,
            deniedScopes: [Keycloak.ScopeRepresentation]? = nil
        ) {
            self.resource = resource
            self.scopes = scopes
            self.policies = policies
            self.status = status
            self.allowedScopes = allowedScopes
            self.deniedScopes = deniedScopes
        }
    }
}

extension Keycloak.EvaluationResultRepresentation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERMIT": .permit
            case "DENY": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permit: "PERMIT"
        case .deny: "DENY"
        case .other(let value): value
        }
    }
}

extension Keycloak.EvaluationResultRepresentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permit
        case deny
        case other(String)
    }
}
