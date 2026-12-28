public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById.Composites {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm.RoleById.Composites {
    public var clients: Keycloak.Path.Realm.RoleById.Composites.Clients { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}
