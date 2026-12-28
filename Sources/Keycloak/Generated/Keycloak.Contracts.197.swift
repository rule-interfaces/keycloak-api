public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role.Composites {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client.Role.Composites {
    public var clients: Keycloak.Path.Realm.Client.Role.Composites.Clients { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}
