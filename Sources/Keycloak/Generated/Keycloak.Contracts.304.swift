import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Workflow.Deactivate {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
        package let type: String
        package let resourceId: String
    }
}

extension Keycloak.Path.Realm.Workflow.Deactivate {
    public func callAsFunction(_ type: String, _ resourceId: String) -> Keycloak.Path.Realm.Workflow.Deactivate.Item {
        .init(contract: contract, realmHeld: realmHeld, id: id, type: type, resourceId: resourceId)
    }
}

extension Keycloak.Path.Realm.Workflow.Deactivate.Item {
    public func run() async throws(Keycloak.Failure) { try await self.contract.realms.workflows.deactivate.run(realm: self.realmHeld, id: self.id, type: self.type, resourceId: self.resourceId) }
}
