import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct FlowAlias: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let flowAlias: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public func flowAlias(_ flowAlias: String) -> Keycloak.Path.Realm.Authentication.FlowAlias { .init(contract: contract, realmHeld: realmHeld, flowAlias: flowAlias) }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias {
    public func copy(_ request: [String: String]) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.copy(realm: self.realmHeld, flowAlias: self.flowAlias, request)
    }
}
