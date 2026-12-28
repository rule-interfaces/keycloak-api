import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public struct Models: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers {
    public var models: Keycloak.Path.Realm.Client.ProtocolMappers.Models { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers.Models {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation] {
        try await self.contract.realms.clients.protocolMappers.models.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        protocol: String? = nil,
        protocolMapper: String? = nil,
        consentRequired: Bool? = nil,
        consentText: String? = nil,
        config: [String: String]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.protocolMappers.models.create(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Create(
                id: id,
                name: name,
                protocol: `protocol`,
                protocolMapper: protocolMapper,
                consentRequired: consentRequired,
                consentText: consentText,
                config: config
            )
        )
    }
}
