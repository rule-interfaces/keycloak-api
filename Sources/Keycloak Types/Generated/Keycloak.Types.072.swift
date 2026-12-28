public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStateRepresentation: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?

        public init(errors: [String]? = nil) {
            self.errors = errors
        }
    }
}
