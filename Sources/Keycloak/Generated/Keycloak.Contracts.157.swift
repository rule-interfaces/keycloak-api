import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct GenerateExampleSamlResponse: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var generateExampleSamlResponse: Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleSamlResponse { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleSamlResponse {
    public func get(audience: String? = nil, scope: String? = nil, userId: String? = nil) async throws(Keycloak.Failure) -> Keycloak.SamlExampleResponse {
        try await self.contract.realms.clients.evaluateScopes.generateExampleSamlResponse.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleSamlResponse.Request.GetQuery(audience: audience, scope: scope, userId: userId)
        )
    }
}
