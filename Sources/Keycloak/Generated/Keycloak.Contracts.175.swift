import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public struct AddModels: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public var addModels: Keycloak.Path.Realm.Client.ProtocolMappers.AddModels { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers.AddModels {
    public func create(_ request: [Keycloak.ProtocolMapperRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.protocolMappers.addModels.create(realm: self.realmHeld, clientUuid: self.clientUuid, request)
    }
}
