public import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Resource: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var resource: Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Resource {
    public func list(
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
    ) async throws(Keycloak.Failure) -> [Keycloak.ResourceRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.resource.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ListQuery(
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

    public func create(
        _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.CreateQuery,
        _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create
    ) async throws(Keycloak.Failure) -> Keycloak.ResourceRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.resource.create(realm: self.realmHeld, clientUuid: self.clientUuid, query, request)
    }
}
