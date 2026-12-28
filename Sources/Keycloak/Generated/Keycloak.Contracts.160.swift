public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct ScopeMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var scopeMappings: Keycloak.Path.Realm.Client.EvaluateScopes.ScopeMappings { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
