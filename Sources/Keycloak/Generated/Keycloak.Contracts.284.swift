import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings.Realm {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings.Realm {
    public var available: Keycloak.Path.Realm.User.RoleMappings.Realm.Available { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Realm.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.users.roleMappings.realm.available.list(realm: self.realmHeld, userId: self.userId)
    }
}
