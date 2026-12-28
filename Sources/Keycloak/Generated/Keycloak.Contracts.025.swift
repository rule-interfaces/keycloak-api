import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct Execution: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let executionId: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public func execution(_ executionId: String) -> Keycloak.Path.Realm.Authentication.Execution { .init(contract: contract, realmHeld: realmHeld, executionId: executionId) }
}

extension Keycloak.Path.Realm.Authentication.Execution {
    public func get() async throws(Keycloak.Failure) -> Keycloak.AuthenticationExecutionRepresentation {
        try await self.contract.realms.authentication.executions.get(realm: self.realmHeld, executionId: self.executionId)
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.executions.delete(realm: self.realmHeld, executionId: self.executionId) }

    public func lowerPriority() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.executions.lowerPriority(realm: self.realmHeld, executionId: self.executionId) }

    public func raisePriority() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.executions.raisePriority(realm: self.realmHeld, executionId: self.executionId) }
}
