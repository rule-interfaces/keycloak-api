import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let resourceId: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep {
    public var permissions: Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep.Permissions {
        .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, resourceId: resourceId)
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.ResourceStep.Permissions {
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
    ) async throws(Keycloak.Failure) -> [Keycloak.PolicyRepresentation] {
        try await self.contract.realms.clients.authz.resourceServer.resource.permissions.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            resourceId: self.resourceId,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.Request.ListQuery(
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
