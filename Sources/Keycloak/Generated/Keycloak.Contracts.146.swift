import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let scopeId: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep {
    public var permissions: Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep.Permissions { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, scopeId: scopeId) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep.Permissions {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.PolicyRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.scope.permissions.list(realm: self.realmHeld, clientUuid: self.clientUuid, scopeId: self.scopeId)
    }
}
