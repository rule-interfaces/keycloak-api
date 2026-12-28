public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct Providers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public var providers: Keycloak.Path.Realm.IdentityProvider.Providers { .init(contract: contract, realmHeld: realmHeld) }
}
