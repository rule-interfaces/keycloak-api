import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.Execution.Config {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let executionId: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Authentication.Execution.Config {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.Authentication.Execution.Config.Item { .init(contract: contract, realmHeld: realmHeld, executionId: executionId, id: id) }
}

extension Keycloak.Path.Realm.Authentication.Execution.Config.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigRepresentation {
        try await self.contract.realms.authentication.executions.config.get(realm: self.realmHeld, executionId: self.executionId, id: self.id)
    }
}
