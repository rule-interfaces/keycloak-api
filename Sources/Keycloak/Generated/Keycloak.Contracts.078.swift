import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organizations {
    public struct Count: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Organizations {
    public var count: Keycloak.Path.Realm.Organizations.Count { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Organizations.Count {
    public func get(exact: Bool? = nil, identityProvider: String? = nil, q: String? = nil, search: String? = nil) async throws(Keycloak.Failure) -> Int64 {
        try await self.contract.realms.organizations.count.get(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.Organizations.Count.Request.GetQuery(exact: exact, identityProvider: identityProvider, q: q, search: search)
        )
    }
}
