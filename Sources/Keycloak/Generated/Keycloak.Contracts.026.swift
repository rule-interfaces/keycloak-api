import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.Execution {
    public struct Config: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let executionId: String
    }
}

extension Keycloak.Path.Realm.Authentication.Execution {
    public var config: Keycloak.Path.Realm.Authentication.Execution.Config { .init(contract: contract, realmHeld: realmHeld, executionId: executionId) }
}

extension Keycloak.Path.Realm.Authentication.Execution.Config {
    public func create(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.executions.config.create(
            realm: self.realmHeld,
            executionId: self.executionId,
            KeycloakContracts1.Realms.Authentication.Executions.Config.Request.Create(id: id, alias: alias, config: config)
        )
    }
}
