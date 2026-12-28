public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientPolicyExecutorRepresentation: Hashable, Sendable, JSON.Coded {
        public var executor: String?
        public var configuration: Keycloak.ClientPolicyExecutorRepresentation.Configuration?

        public init(executor: String? = nil, configuration: Keycloak.ClientPolicyExecutorRepresentation.Configuration? = nil) {
            self.executor = executor
            self.configuration = configuration
        }
    }
}

extension Keycloak.ClientPolicyExecutorRepresentation {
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
