import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm {
    public var composite: Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm.Composite { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.organizations.groups.roleMappings.realm.composite.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
