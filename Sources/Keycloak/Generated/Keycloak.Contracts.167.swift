public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Management: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var management: Keycloak.Path.Realm.Client.Management { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
