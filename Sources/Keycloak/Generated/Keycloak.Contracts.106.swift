import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public func client(_ client: String) -> Keycloak.Path.Realm.ClientScope.ScopeMappings.Client { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId, client: client) }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientScopes.scopeMappings.clients.list(realm: self.realmHeld, clientScopeId: self.clientScopeId, client: self.client)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.scopeMappings.clients.create(realm: self.realmHeld, clientScopeId: self.clientScopeId, client: self.client, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.scopeMappings.clients.delete(realm: self.realmHeld, clientScopeId: self.clientScopeId, client: self.client, request)
    }
}
