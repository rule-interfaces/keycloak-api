import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.DefaultOptionalClientScopes {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.DefaultOptionalClientScopes {
    public func callAsFunction(_ clientScopeId: String) -> Keycloak.Path.Realm.DefaultOptionalClientScopes.Item { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.DefaultOptionalClientScopes.Item {
    public func add() async throws(Keycloak.Failure) { try await self.contract.realms.defaultOptionalClientScopes.add(realm: self.realmHeld, clientScopeId: self.clientScopeId) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.defaultOptionalClientScopes.delete(realm: self.realmHeld, clientScopeId: self.clientScopeId) }
}
