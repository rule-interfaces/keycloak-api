public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission {
    public struct Search: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission {
    public var search: Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission.Search { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission.Search {
    public func get(fields: String? = nil, name: String? = nil) async throws(Keycloak.Failure) -> Keycloak.AbstractPolicyRepresentation? {
        try await self.contract.realms.clients.authz.resourceServer.permission.search.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Request.GetQuery(fields: fields, name: name)
        ).body
    }

    public func getReply(fields: String? = nil, name: String? = nil) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Keycloak.AbstractPolicyRepresentation?> {
        try await self.contract.realms.clients.authz.resourceServer.permission.search.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Request.GetQuery(fields: fields, name: name)
        )
    }
}
