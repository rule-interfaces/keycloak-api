import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep {
    public struct Resources: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let scopeId: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep {
    public var resources: Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep.Resources { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, scopeId: scopeId) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep.Resources {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ResourceRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.scope.resources.list(realm: self.realmHeld, clientUuid: self.clientUuid, scopeId: self.scopeId)
    }
}
