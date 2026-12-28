public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct OfflineSessions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var offlineSessions: Keycloak.Path.Realm.User.OfflineSessions { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}
