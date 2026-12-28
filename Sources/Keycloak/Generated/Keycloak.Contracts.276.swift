import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var groups: Keycloak.Path.Realm.User.Groups { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.Groups {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.users.groups.list(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.Groups.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max, search: search)
        )
    }
}
