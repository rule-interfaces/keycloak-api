import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Groups {
    public struct Count: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Groups {
    public var count: Keycloak.Path.Realm.Groups.Count { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Groups.Count {
    public func get(search: String? = nil, top: Bool? = nil) async throws(Keycloak.Failure) -> [String: Int64] {
        try await self.contract.realms.groups.count.get(realm: self.realmHeld, KeycloakContracts3.Realms.Groups.Count.Request.GetQuery(search: search, top: top))
    }
}
