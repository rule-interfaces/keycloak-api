import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientScopeId: String
    }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings {
    public var realm: Keycloak.Path.Realm.ClientScope.ScopeMappings.Realm { .init(contract: contract, realmHeld: realmHeld, clientScopeId: clientScopeId) }
}

extension Keycloak.Path.Realm.ClientScope.ScopeMappings.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clientScopes.scopeMappings.realm.list(realm: self.realmHeld, clientScopeId: self.clientScopeId)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.scopeMappings.realm.create(realm: self.realmHeld, clientScopeId: self.clientScopeId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientScopes.scopeMappings.realm.delete(realm: self.realmHeld, clientScopeId: self.clientScopeId, request)
    }
}
