import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.DefaultDefaultClientScopes {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.DefaultDefaultClientScopes {
    public func callAsFunction(_ clientScopeId: String) -> Keycloak.Path.Realm.DefaultDefaultClientScopes.Item { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.DefaultDefaultClientScopes.Item {
    public func add() async throws(Keycloak.Failure) { try await self.contract.realms.defaultDefaultClientScopes.add(realm: self.realmHeld, clientScopeId: self.clientScopeId) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.defaultDefaultClientScopes.delete(realm: self.realmHeld, clientScopeId: self.clientScopeId) }
}
