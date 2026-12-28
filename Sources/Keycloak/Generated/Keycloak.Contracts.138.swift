import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Scope: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var scope: Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope {
    public func list(first: Int32? = nil, max: Int32? = nil, name: String? = nil, scopeId: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.ScopeRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.scope.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.ListQuery(first: first, max: max, name: name, scopeId: scopeId)
        )
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        iconUri: String? = nil,
        policies: [Keycloak.PolicyRepresentation]? = nil,
        resources: [Keycloak.ResourceRepresentation]? = nil,
        displayName: String? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.ScopeRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.scope.create(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Create(id: id, name: name, iconUri: iconUri, policies: policies, resources: resources, displayName: displayName)
        )
    }
}
