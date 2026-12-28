import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public struct AddModels: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers {
    public var addModels: Keycloak.Path.Realm.ClientScope.ProtocolMappers.AddModels { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientScope.ProtocolMappers.AddModels {
    public func create(_ request: [Keycloak.ProtocolMapperRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.protocolMappers.addModels.create(realm: self.realmHeld, clientScopeId: self.clientScopeId, request)
    }
}
