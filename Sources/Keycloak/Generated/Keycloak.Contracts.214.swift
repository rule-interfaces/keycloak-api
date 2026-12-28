public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings {
    public var clients: Keycloak.Path.Realm.Group.RoleMappings.Clients { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}
