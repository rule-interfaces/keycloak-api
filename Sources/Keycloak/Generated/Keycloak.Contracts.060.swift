public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct IdentityProvider: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var identityProvider: Keycloak.Path.Realm.IdentityProvider { .init(contract: contract, realmHeld: realmHeld) }
}
