public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct RoleContainer: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleContainerId: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public func roleContainer(_ roleContainerId: String) -> Keycloak.Path.Realm.Client.EvaluateScopes.RoleContainer {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleContainerId: roleContainerId)
    }
}
