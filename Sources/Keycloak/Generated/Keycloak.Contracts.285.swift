import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings.Realm {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings.Realm {
    public var composite: Keycloak.Path.Realm.User.RoleMappings.Realm.Composite { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Realm.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.users.roleMappings.realm.composite.list(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
