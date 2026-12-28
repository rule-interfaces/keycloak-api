public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientProfileRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var executors: [Keycloak.ClientPolicyExecutorRepresentation]?

        public init(name: String? = nil, description: String? = nil, executors: [Keycloak.ClientPolicyExecutorRepresentation]? = nil) {
            self.name = name
            self.description = description
            self.executors = executors
        }
    }
}
