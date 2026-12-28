import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public struct ProtocolMappers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes {
    public var protocolMappers: Keycloak.Path.Realm.Client.EvaluateScopes.ProtocolMappers { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.EvaluateScopes.ProtocolMappers {
    public func list(scope: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperEvaluationRepresentation] {
        try await self.contract.realms.clients.evaluateScopes.protocolMappers.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.EvaluateScopes.ProtocolMappers.Request.ListQuery(scope: scope)
        )
    }
}
