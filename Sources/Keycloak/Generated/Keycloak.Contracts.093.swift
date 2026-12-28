import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Workflows {
    public struct ScheduledStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let resourceId: String
    }
}

extension Keycloak.Path.Realm.Workflows {
    public func scheduled(_ resourceId: String) -> Keycloak.Path.Realm.Workflows.ScheduledStep { .init(contract: contract, realmHeld: realmHeld, resourceId: resourceId) }
}

extension Keycloak.Path.Realm.Workflows.ScheduledStep {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.WorkflowRepresentation] {
        try await self.contract.realms.workflows.scheduled.list(realm: self.realmHeld, resourceId: self.resourceId)
    }
}
