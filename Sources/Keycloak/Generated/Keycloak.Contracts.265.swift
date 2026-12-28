public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm.RoleById {
    public var management: Keycloak.Path.Realm.RoleById.Management { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}
