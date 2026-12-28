public import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct ResourceStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let resourceId: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public func resource(_ resourceId: String) -> Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, resourceId: resourceId)
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep {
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
    ) async throws(Keycloak.Failure) -> Keycloak.ResourceRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.resource.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            resourceId: self.resourceId,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.GetQuery(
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

    public func replace(
        _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ReplaceQuery,
        _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.resource.replace(realm: self.realmHeld, clientUuid: self.clientUuid, resourceId: self.resourceId, query, request)
    }

    public func delete(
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
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.resource.delete(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            resourceId: self.resourceId,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.DeleteQuery(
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
