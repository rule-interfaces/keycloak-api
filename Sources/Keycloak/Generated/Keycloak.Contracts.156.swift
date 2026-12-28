import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct GenerateExampleIdToken: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var generateExampleIdToken: Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleIdToken { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleIdToken {
    public func get(audience: String? = nil, scope: String? = nil, userId: String? = nil) async throws(Keycloak.Failure) -> Keycloak.IDToken {
        try await self.contract.realms.clients.evaluateScopes.generateExampleIdToken.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleIdToken.Request.GetQuery(audience: audience, scope: scope, userId: userId)
        )
    }
}
