public import Keycloak_Types

extension Keycloak.Path.Realm.Role.Composites {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role.Composites {
    public var clients: Keycloak.Path.Realm.Role.Composites.Clients { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}
