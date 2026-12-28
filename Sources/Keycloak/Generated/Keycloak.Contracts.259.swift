import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role {
    public struct Users: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role {
    public var users: Keycloak.Path.Realm.Role.Users { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role.Users {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.UserRepresentation] {
        try await self.contract.realms.roles.users.list(
            realm: self.realmHeld,
            roleName: self.roleName,
            KeycloakContracts3.Realms.Roles.Users.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max)
        )
    }
}
