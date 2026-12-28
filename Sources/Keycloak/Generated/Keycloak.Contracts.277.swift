import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.Groups {
    public struct Count: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User.Groups {
    public var count: Keycloak.Path.Realm.User.Groups.Count { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.Groups.Count {
    public func get(search: String? = nil) async throws(Keycloak.Failure) -> [String: Int64] {
        try await self.contract.realms.users.groups.count.get(realm: self.realmHeld, userId: self.userId, KeycloakContracts4.Realms.Users.Groups.Count.Request.GetQuery(search: search))
    }
}
