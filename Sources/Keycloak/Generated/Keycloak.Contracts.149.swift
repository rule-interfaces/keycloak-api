public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Certificates: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var certificates: Keycloak.Path.Realm.Client.Certificates { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
