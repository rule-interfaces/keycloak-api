import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group {
    public struct RoleMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group {
    public var roleMappings: Keycloak.Path.Realm.Organization.Group.RoleMappings { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation {
        try await self.contract.realms.organizations.groups.roleMappings.get(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId)
    }
}
