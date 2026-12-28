import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers {
    public struct ProtocolStep2: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
        package let `protocol`: String
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers {
    public func `protocol`(_ `protocol`: String) -> Keycloak.Path.Realm.ClientTemplate.ProtocolMappers.ProtocolStep2 {
        .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId, protocol: `protocol`)
    }
}

extension Keycloak.Path.Realm.ClientTemplate.ProtocolMappers.ProtocolStep2 {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation] {
        try await self.contract.realms.clientTemplates.protocolMappers.protocolValue.list(realm: self.realmHeld, clientScopeId: self.clientScopeId, protocol: self.`protocol`)
    }
}
