import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct GenerateExampleAccessToken: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var generateExampleAccessToken: Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleAccessToken { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleAccessToken {
    public func get(audience: String? = nil, scope: String? = nil, userId: String? = nil) async throws(Keycloak.Failure) -> Keycloak.AccessToken {
        try await self.contract.realms.clients.evaluateScopes.generateExampleAccessToken.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Request.GetQuery(audience: audience, scope: scope, userId: userId)
        )
    }
}
