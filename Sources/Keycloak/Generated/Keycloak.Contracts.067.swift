public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public var management: Keycloak.Path.Realm.IdentityProvider.Instance.Management { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}
