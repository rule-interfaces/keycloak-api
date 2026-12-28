public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct ConfigDescription: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var configDescription: Keycloak.Path.Realm.Authentication.ConfigDescription { .init(contract: contract, realmHeld: realmHeld) }
}
