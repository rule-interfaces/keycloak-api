public import Keycloak_Types

extension Keycloak.Path.Realm.Group {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group {
    public var management: Keycloak.Path.Realm.Group.Management { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}
