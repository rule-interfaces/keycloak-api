public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings {
    public var clients: Keycloak.Path.Realm.User.RoleMappings.Clients { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}
