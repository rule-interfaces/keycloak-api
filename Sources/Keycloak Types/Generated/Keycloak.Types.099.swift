import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyResultRepresentation: Hashable, Sendable, JSON.Coded {
        public var policy: Keycloak.PolicyRepresentation?
        public var status: Keycloak.PolicyResultRepresentation.Status?
        @Named("associatedPolicies")
        public var associatedPolicies: [Keycloak.PolicyResultRepresentation]?
        public var scopes: [String]?
        @Named("resourceType")
        public var resourceType: String?

        public init(
            policy: Keycloak.PolicyRepresentation? = nil,
            status: Keycloak.PolicyResultRepresentation.Status? = nil,
            associatedPolicies: [Keycloak.PolicyResultRepresentation]? = nil,
            scopes: [String]? = nil,
            resourceType: String? = nil
        ) {
            self.policy = policy
            self.status = status
            self.associatedPolicies = associatedPolicies
            self.scopes = scopes
            self.resourceType = resourceType
        }
    }
}

extension Keycloak.PolicyResultRepresentation.Status {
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

extension Keycloak.PolicyResultRepresentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permit
        case deny
        case other(String)
    }
}
