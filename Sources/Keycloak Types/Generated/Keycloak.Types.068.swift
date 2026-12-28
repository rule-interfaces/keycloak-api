import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var enabled: Bool?
        public var on: String?
        public var schedule: Keycloak.WorkflowScheduleRepresentation?
        public var concurrency: Keycloak.WorkflowConcurrencyRepresentation?
        public var `if`: String?
        public var steps: [Keycloak.WorkflowStepRepresentation]?
        public var state: Keycloak.WorkflowStateRepresentation?
        public var with: [String: [String]]?
        @Named("cancelInProgress")
        public var cancelInProgress: String?
        @Named("restartInProgress")
        public var restartInProgress: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            enabled: Bool? = nil,
            on: String? = nil,
            schedule: Keycloak.WorkflowScheduleRepresentation? = nil,
            concurrency: Keycloak.WorkflowConcurrencyRepresentation? = nil,
            if: String? = nil,
            steps: [Keycloak.WorkflowStepRepresentation]? = nil,
            state: Keycloak.WorkflowStateRepresentation? = nil,
            with: [String: [String]]? = nil,
            cancelInProgress: String? = nil,
            restartInProgress: String? = nil
        ) {
            self.id = id
            self.name = name
            self.enabled = enabled
            self.on = on
            self.schedule = schedule
            self.concurrency = concurrency
            self.`if` = `if`
            self.steps = steps
            self.state = state
            self.with = with
            self.cancelInProgress = cancelInProgress
            self.restartInProgress = restartInProgress
        }
    }
}
