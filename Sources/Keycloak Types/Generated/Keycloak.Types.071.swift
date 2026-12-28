import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStepRepresentation: Hashable, Sendable, JSON.Coded {
        public var uses: String?
        public var after: String?
        @Named("scheduled-at")
        public var scheduledAt: Int64?
        public var status: Keycloak.WorkflowStepRepresentation.Status?
        public var id: String?
        public var config: [String: [String]]?

        public init(
            uses: String? = nil,
            after: String? = nil,
            scheduledAt: Int64? = nil,
            status: Keycloak.WorkflowStepRepresentation.Status? = nil,
            id: String? = nil,
            config: [String: [String]]? = nil
        ) {
            self.uses = uses
            self.after = after
            self.scheduledAt = scheduledAt
            self.status = status
            self.id = id
            self.config = config
        }
    }
}

extension Keycloak.WorkflowStepRepresentation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "PENDING": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .pending: "PENDING"
        case .other(let value): value
        }
    }
}

extension Keycloak.WorkflowStepRepresentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case pending
        case other(String)
    }
}
