import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Workflow: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm {
    public func workflow(_ id: String) -> Keycloak.Path.Realm.Workflow { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.Workflow {
    public func get(includeId: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.WorkflowRepresentation {
        try await self.contract.realms.workflows.get(realm: self.realmHeld, id: self.id, KeycloakContracts4.Realms.Workflows.Request.GetQuery(includeId: includeId))
    }

    public func replace(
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
        try await self.contract.realms.workflows.replace(
            realm: self.realmHeld,
            id: self.id,
            KeycloakContracts4.Realms.Workflows.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.workflows.delete(realm: self.realmHeld, id: self.id) }
}
