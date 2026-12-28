public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client.Role {
    public var management: Keycloak.Path.Realm.Client.Role.Management { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}
