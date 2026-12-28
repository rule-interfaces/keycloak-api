import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public struct Models: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public var models: Keycloak.Path.Realm.ClientScope.ProtocolMappers.Models { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers.Models {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation] {
        try await self.contract.realms.clientScopes.protocolMappers.models.list(realm: self.realmHeld, clientScopeId: self.clientScopeId)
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
        try await self.contract.realms.clientScopes.protocolMappers.models.create(
            realm: self.realmHeld,
            clientScopeId: self.clientScopeId,
            KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models.Request.Create(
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
