public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Sessions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var sessions: Keycloak.Path.Realm.Sessions { .init(contract: contract, realmHeld: realmHeld) }
}
