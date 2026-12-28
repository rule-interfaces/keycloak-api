import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientTemplates: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientTemplates: Keycloak.Path.Realm.ClientTemplates { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientTemplates {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] { try await self.contract.realms.clientTemplates.list(realm: self.realmHeld) }

    public func create(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        protocol: String? = nil,
        attributes: [String: String]? = nil,
        protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientTemplates.create(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientTemplates.Request.Create(id: id, name: name, description: description, protocol: `protocol`, attributes: attributes, protocolMappers: protocolMappers)
        )
    }
}
