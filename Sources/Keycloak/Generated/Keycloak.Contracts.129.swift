import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission {
    public struct Evaluate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission {
    public var evaluate: Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission.Evaluate { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission.Evaluate {
    public func create(
        context: [String: [String: String]]? = nil,
        resources: [Keycloak.ResourceRepresentation]? = nil,
        resourceType: String? = nil,
        clientId: String? = nil,
        userId: String? = nil,
        roleIds: [String]? = nil,
        entitlements: Bool? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.PolicyEvaluationResponse {
        try await self.contract.realms.clients.authz.resourceServer.permission.evaluate.create(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate.Request.Create(
                context: context,
                resources: resources,
                resourceType: resourceType,
                clientId: clientId,
                userId: userId,
                roleIds: roleIds,
                entitlements: entitlements
            )
        )
    }
}
