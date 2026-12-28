public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions {
    public struct Flow: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let flowAlias: String
    }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions {
    public var flow: Keycloak.Path.Realm.Authentication.FlowAlias.Executions.Flow { .init(contract: contract, realmHeld: realmHeld, flowAlias: flowAlias) }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions.Flow {
    public func create(_ request: JSON) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.executions.flow.create(realm: self.realmHeld, flowAlias: self.flowAlias, request)
    }
}
