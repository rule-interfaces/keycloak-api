public import HTTP
public import HTTP_Router_Reply
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource {
    public struct Search: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource {
    public var search: Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource.Search { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource.Search {
    public func get(
        id: String? = nil,
        deep: Bool? = nil,
        exactName: Bool? = nil,
        first: Int32? = nil,
        matchingUri: Bool? = nil,
        max: Int32? = nil,
        name: String? = nil,
        owner: String? = nil,
        scope: String? = nil,
        type: String? = nil,
        uri: String? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.ResourceRepresentation? {
        try await self.contract.realms.clients.authz.resourceServer.resource.search.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search.Request.GetQuery(
                id: id,
                deep: deep,
                exactName: exactName,
                first: first,
                matchingUri: matchingUri,
                max: max,
                name: name,
                owner: owner,
                scope: scope,
                type: type,
                uri: uri
            )
        ).body
    }

    public func getReply(
        id: String? = nil,
        deep: Bool? = nil,
        exactName: Bool? = nil,
        first: Int32? = nil,
        matchingUri: Bool? = nil,
        max: Int32? = nil,
        name: String? = nil,
        owner: String? = nil,
        scope: String? = nil,
        type: String? = nil,
        uri: String? = nil
    ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Keycloak.ResourceRepresentation?> {
        try await self.contract.realms.clients.authz.resourceServer.resource.search.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search.Request.GetQuery(
                id: id,
                deep: deep,
                exactName: exactName,
                first: first,
                matchingUri: matchingUri,
                max: max,
                name: name,
                owner: owner,
                scope: scope,
                type: type,
                uri: uri
            )
        )
    }
}
