public import JSON
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct GenerateExampleUserinfo: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var generateExampleUserinfo: Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleUserinfo { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.GenerateExampleUserinfo {
    public func get(scope: String? = nil, userId: String? = nil) async throws(Keycloak.Failure) -> JSON {
        try await self.contract.realms.clients.evaluateScopes.generateExampleUserinfo.get(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Request.GetQuery(scope: scope, userId: userId)
        )
    }
}
