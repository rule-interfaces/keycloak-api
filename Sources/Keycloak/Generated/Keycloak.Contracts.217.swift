import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings.Realm {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Realm {
    public var composite: Keycloak.Path.Realm.Group.RoleMappings.Realm.Composite { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Realm.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.groups.roleMappings.realm.composite.list(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
