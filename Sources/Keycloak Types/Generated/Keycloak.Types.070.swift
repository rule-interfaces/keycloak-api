import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowConcurrencyRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("cancel-in-progress")
        public var cancelInProgress: String?
        @Named("restart-in-progress")
        public var restartInProgress: String?

        public init(cancelInProgress: String? = nil, restartInProgress: String? = nil) {
            self.cancelInProgress = cancelInProgress
            self.restartInProgress = restartInProgress
        }
    }
}
