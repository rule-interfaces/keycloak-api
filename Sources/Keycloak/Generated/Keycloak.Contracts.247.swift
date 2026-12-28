import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
    public var composite: Keycloak.Path.Realm.Organization.Group.RoleMappings.Client.Composite { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId, clientId: clientId) }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.organizations.groups.roleMappings.clients.composite.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            groupId: self.groupId,
            clientId: self.clientId,
            KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
