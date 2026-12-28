import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers {
    public struct AddModels: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers {
    public var addModels: Keycloak.Path.Realm.ClientTemplate.ProtocolMappers.AddModels { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers.AddModels {
    public func create(_ request: [Keycloak.ProtocolMapperRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientTemplates.protocolMappers.addModels.create(realm: self.realmHeld, clientScopeId: self.clientScopeId, request)
    }
}
