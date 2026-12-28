public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientPolicies: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientPolicies: Keycloak.Path.Realm.ClientPolicies { .init(contract: contract, realmHeld: realmHeld) }
}
