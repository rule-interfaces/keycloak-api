public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyEvaluationResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Keycloak.EvaluationResultRepresentation]?
        public var entitlements: Bool?
        public var status: Keycloak.PolicyEvaluationResponse.Status?
        public var rpt: Keycloak.AccessToken?

        @inline(never)
        public init(results: [Keycloak.EvaluationResultRepresentation]? = nil, entitlements: Bool? = nil, status: Keycloak.PolicyEvaluationResponse.Status? = nil, rpt: Keycloak.AccessToken? = nil) {
            self.results = results
            self.entitlements = entitlements
            self.status = status
            self.rpt = rpt
        }
    }
}

extension Keycloak.PolicyEvaluationResponse.Status {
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

extension Keycloak.PolicyEvaluationResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permit
        case deny
        case other(String)
    }
}
