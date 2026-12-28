import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Workflow.Activate {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
        package let type: String
        package let resourceId: String
    }
}

extension Keycloak.Path.Realm.Workflow.Activate {
    public func callAsFunction(_ type: String, _ resourceId: String) -> Keycloak.Path.Realm.Workflow.Activate.Item {
        .init(contract: contract, realmHeld: realmHeld, id: id, type: type, resourceId: resourceId)
    }
}

extension Keycloak.Path.Realm.Workflow.Activate.Item {
    public func run(notBefore: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.workflows.activate.run(
            realm: self.realmHeld,
            id: self.id,
            type: self.type,
            resourceId: self.resourceId,
            KeycloakContracts4.Realms.Workflows.Activate.Request.RunQuery(notBefore: notBefore)
        )
    }
}
