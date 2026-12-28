import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct ScopeStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let scopeId: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public func scope(_ scopeId: String) -> Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, scopeId: scopeId) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ScopeStep {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ScopeRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.scope.get(realm: self.realmHeld, clientUuid: self.clientUuid, scopeId: self.scopeId)
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        iconUri: String? = nil,
        policies: [Keycloak.PolicyRepresentation]? = nil,
        resources: [Keycloak.ResourceRepresentation]? = nil,
        displayName: String? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.scope.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            scopeId: self.scopeId,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Replace(id: id, name: name, iconUri: iconUri, policies: policies, resources: resources, displayName: displayName)
        )
    }

    public func delete() async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.scope.delete(realm: self.realmHeld, clientUuid: self.clientUuid, scopeId: self.scopeId)
    }
}
