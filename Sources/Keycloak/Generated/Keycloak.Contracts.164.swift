public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Installation: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var installation: Keycloak.Path.Realm.Client.Installation { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
