public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientPolicyRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var enabled: Bool?
        public var mode: String?
        public var conditions: [Keycloak.ClientPolicyConditionRepresentation]?
        public var profiles: [String]?

        public init(
            name: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            mode: String? = nil,
            conditions: [Keycloak.ClientPolicyConditionRepresentation]? = nil,
            profiles: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.enabled = enabled
            self.mode = mode
            self.conditions = conditions
            self.profiles = profiles
        }
    }
}
