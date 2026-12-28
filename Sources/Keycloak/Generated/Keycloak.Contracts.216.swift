import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings.Realm {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Realm {
    public var available: Keycloak.Path.Realm.Group.RoleMappings.Realm.Available { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Realm.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.groups.roleMappings.realm.available.list(realm: self.realmHeld, groupId: self.groupId)
    }
}
