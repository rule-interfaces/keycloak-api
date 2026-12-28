import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientPoliciesRepresentation: Hashable, Sendable, JSON.Coded {
        public var policies: [Keycloak.ClientPolicyRepresentation]?
        @Named("globalPolicies")
        public var globalPolicies: [Keycloak.ClientPolicyRepresentation]?

        public init(policies: [Keycloak.ClientPolicyRepresentation]? = nil, globalPolicies: [Keycloak.ClientPolicyRepresentation]? = nil) {
            self.policies = policies
            self.globalPolicies = globalPolicies
        }
    }
}
