public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientPolicyConditionRepresentation: Hashable, Sendable, JSON.Coded {
        public var condition: String?
        public var configuration: Keycloak.ClientPolicyConditionRepresentation.Configuration?

        public init(condition: String? = nil, configuration: Keycloak.ClientPolicyConditionRepresentation.Configuration? = nil) {
            self.condition = condition
            self.configuration = configuration
        }
    }
}

extension Keycloak.ClientPolicyConditionRepresentation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var value: JSON?
        public var empty: Bool?
        @Rest
        public var additional: [String: JSON]

        public init(value: JSON? = nil, empty: Bool? = nil, additional: [String: JSON] = [:]) {
            self.value = value
            self.empty = empty
            self.additional = additional
        }
    }
}
