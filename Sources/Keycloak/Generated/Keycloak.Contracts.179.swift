import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public struct ProtocolStep2: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let `protocol`: String
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public func `protocol`(_ `protocol`: String) -> Keycloak.Path.Realm.Client.ProtocolMappers.ProtocolStep2 {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, protocol: `protocol`)
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers.ProtocolStep2 {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation] {
        try await self.contract.realms.clients.protocolMappers.protocolValue.list(realm: self.realmHeld, clientUuid: self.clientUuid, protocol: self.`protocol`)
    }
}
