import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientPolicies {
    public struct Policies: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.ClientPolicies {
    public var policies: Keycloak.Path.Realm.ClientPolicies.Policies { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientPolicies.Policies {
    public func get(includeGlobalPolicies: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.ClientPoliciesRepresentation {
        try await self.contract.realms.clientPolicies.policies.get(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientPolicies.Policies.Request.GetQuery(includeGlobalPolicies: includeGlobalPolicies)
        )
    }

    public func replace(policies: [Keycloak.ClientPolicyRepresentation]? = nil, globalPolicies: [Keycloak.ClientPolicyRepresentation]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientPolicies.policies.replace(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientPolicies.Policies.Request.Replace(policies: policies, globalPolicies: globalPolicies)
        )
    }
}
