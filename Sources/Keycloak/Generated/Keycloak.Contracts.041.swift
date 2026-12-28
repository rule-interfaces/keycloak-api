import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientScopes: Keycloak.Path.Realm.ClientScopes { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] { try await self.contract.realms.clientScopes.list(realm: self.realmHeld) }

    public func create(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        protocol: String? = nil,
        attributes: [String: String]? = nil,
        protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.create(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientScopes.Request.Create(id: id, name: name, description: description, protocol: `protocol`, attributes: attributes, protocolMappers: protocolMappers)
        )
    }
}
