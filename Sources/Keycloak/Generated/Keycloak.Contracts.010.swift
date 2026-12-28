public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Authentication: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var authentication: Keycloak.Path.Realm.Authentication { .init(contract: contract, realmHeld: realmHeld) }
}
