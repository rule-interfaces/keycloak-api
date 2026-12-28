public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct ProtocolMappers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var protocolMappers: Keycloak.Path.Realm.Client.ProtocolMappers { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
