public import Keycloak_Types

extension Keycloak.Path.Realm.Role {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role {
    public var management: Keycloak.Path.Realm.Role.Management { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}
