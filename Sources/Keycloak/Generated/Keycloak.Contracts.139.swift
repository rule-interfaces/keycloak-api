public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope {
    public struct Search: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope {
    public var search: Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope.Search { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Scope.Search {
    public func list(name: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.ScopeRepresentation]? {
        try await self.contract.realms.clients.authz.resourceServer.scope.search.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.Request.ListQuery(name: name)
        ).body
    }

    public func listReply(name: String? = nil) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Keycloak.ScopeRepresentation]?> {
        try await self.contract.realms.clients.authz.resourceServer.scope.search.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.Request.ListQuery(name: name)
        )
    }
}
