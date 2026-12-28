import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts4.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            var migrate: KeycloakContracts4.Realms.Workflows.Migrate { get }
            var scheduled: KeycloakContracts4.Realms.Workflows.Scheduled { get }
            var activate: KeycloakContracts4.Realms.Workflows.Activate { get }
            var deactivate: KeycloakContracts4.Realms.Workflows.Deactivate { get }
            func list(realm: String, _ query: KeycloakContracts4.Realms.Workflows.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.WorkflowRepresentation]
            func create(realm: String, _ request: KeycloakContracts4.Realms.Workflows.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, id: String, _ query: KeycloakContracts4.Realms.Workflows.Request.GetQuery) async throws(Keycloak.Failure) -> Keycloak.WorkflowRepresentation
            func replace(realm: String, id: String, _ request: KeycloakContracts4.Realms.Workflows.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Workflows: HTTP.Interface {}

extension KeycloakContracts4.Realms.Workflows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "workflows"
        HTTP.Query.form(KeycloakContracts4.Realms.Workflows.Request.ListQuery.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "workflows"
        HTTP.Body.json(KeycloakContracts4.Realms.Workflows.Request.Create.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "workflows"
        \.id
        HTTP.Query.form(KeycloakContracts4.Realms.Workflows.Request.GetQuery.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "workflows"
        \.id
        HTTP.Body.json(KeycloakContracts4.Realms.Workflows.Request.Replace.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "workflows"
        \.id
    }
}

extension KeycloakContracts4.Realms.Workflows {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var exact: Bool?
        public var first: Int32?
        public var max: Int32?
        public var search: String?

        public init(exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) {
            self.exact = exact
            self.first = first
            self.max = max
            self.search = search
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension KeycloakContracts4.Realms.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeId")
        public var includeId: Bool?

        public init(includeId: Bool? = nil) {
            self.includeId = includeId
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
