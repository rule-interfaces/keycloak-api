import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Workflows: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var workflows: Keycloak.Path.Realm.Workflows { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Workflows {
    public func list(exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.WorkflowRepresentation] {
        try await self.contract.realms.workflows.list(realm: self.realmHeld, KeycloakContracts4.Realms.Workflows.Request.ListQuery(exact: exact, first: first, max: max, search: search))
    }

    public func create(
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
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.workflows.create(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.Workflows.Request.Create(
                id: id,
                name: name,
                enabled: enabled,
                on: on,
                schedule: schedule,
                concurrency: concurrency,
                if: `if`,
                steps: steps,
                state: state,
                with: with,
                cancelInProgress: cancelInProgress,
                restartInProgress: restartInProgress
            )
        )
    }
}
