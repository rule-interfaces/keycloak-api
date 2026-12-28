import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.OptionalClientScopes {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.Client.OptionalClientScopes {
    public func callAsFunction(_ clientScopeId: String) -> Keycloak.Path.Realm.Client.OptionalClientScopes.Item {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, clientScopeId: clientScopeId)
    }
}

extension Keycloak.Path.Realm.Client.OptionalClientScopes.Item {
    public func add() async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.optionalClientScopes.add(realm: self.realmHeld, clientUuid: self.clientUuid, clientScopeId: self.clientScopeId)
    }

    public func delete() async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.optionalClientScopes.delete(realm: self.realmHeld, clientUuid: self.clientUuid, clientScopeId: self.clientScopeId)
    }
}
