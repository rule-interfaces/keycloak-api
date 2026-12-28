import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientScope: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm {
    public func clientScope(_ clientScopeId: String) -> Keycloak.Path.Realm.ClientScope { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientScope {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ClientScopeRepresentation {
        try await self.contract.realms.clientScopes.get(realm: self.realmHeld, clientScopeId: self.clientScopeId)
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        protocol: String? = nil,
        attributes: [String: String]? = nil,
        protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.replace(
            realm: self.realmHeld,
            clientScopeId: self.clientScopeId,
            KeycloakContracts1.Realms.ClientScopes.Request.Replace(id: id, name: name, description: description, protocol: `protocol`, attributes: attributes, protocolMappers: protocolMappers)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clientScopes.delete(realm: self.realmHeld, clientScopeId: self.clientScopeId) }
}
