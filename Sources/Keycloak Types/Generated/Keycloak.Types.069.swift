import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowScheduleRepresentation: Hashable, Sendable, JSON.Coded {
        public var after: String?
        @Named("batch-size")
        public var batchSize: Int32?

        public init(after: String? = nil, batchSize: Int32? = nil) {
            self.after = after
            self.batchSize = batchSize
        }
    }
}
