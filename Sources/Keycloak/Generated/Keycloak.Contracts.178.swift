public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public struct ProtocolStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public var `protocol`: Keycloak.Path.Realm.Client.ProtocolMappers.ProtocolStep { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}
