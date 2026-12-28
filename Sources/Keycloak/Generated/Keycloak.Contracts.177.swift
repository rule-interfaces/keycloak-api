import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.ProtocolMappers.Models {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers.Models {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.Client.ProtocolMappers.Models.Item { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, id: id) }
}

extension Keycloak.Path.Realm.Client.ProtocolMappers.Models.Item {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ProtocolMapperRepresentation {
        try await self.contract.realms.clients.protocolMappers.models.get(realm: self.realmHeld, clientUuid: self.clientUuid, id: self.id)
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        protocol: String? = nil,
        protocolMapper: String? = nil,
        consentRequired: Bool? = nil,
        consentText: String? = nil,
        config: [String: String]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.protocolMappers.models.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            id: self.id,
            KeycloakContracts2.Realms.Clients.ProtocolMappers.Models.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clients.protocolMappers.models.delete(realm: self.realmHeld, clientUuid: self.clientUuid, id: self.id) }
}
