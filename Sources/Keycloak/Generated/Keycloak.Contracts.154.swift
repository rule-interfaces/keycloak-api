public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct EvaluateScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var evaluateScopes: Keycloak.Path.Realm.Client.EvaluateScopes { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
