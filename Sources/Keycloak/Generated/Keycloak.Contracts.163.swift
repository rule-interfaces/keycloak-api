import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes.RoleContainer {
    public struct NotGranted: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleContainerId: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.RoleContainer {
    public var notGranted: Keycloak.Path.Realm.Client.EvaluateScopes.RoleContainer.NotGranted {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleContainerId: roleContainerId)
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.RoleContainer.NotGranted {
    public func list(scope: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.evaluateScopes.scopeMappings.notGranted.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            roleContainerId: self.roleContainerId,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.Request.ListQuery(scope: scope)
        )
    }
}
