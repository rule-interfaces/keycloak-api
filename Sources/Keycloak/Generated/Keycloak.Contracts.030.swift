public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions {
    public struct Execution: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let flowAlias: String
    }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions {
    public var execution: Keycloak.Path.Realm.Authentication.FlowAlias.Executions.Execution { .init(contract: contract, realmHeld: realmHeld, flowAlias: flowAlias) }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions.Execution {
    public func create(_ request: JSON) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.executions.execution.create(realm: self.realmHeld, flowAlias: self.flowAlias, request)
    }
}
