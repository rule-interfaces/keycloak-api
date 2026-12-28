import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
    public var available: Keycloak.Path.Realm.Organization.Group.RoleMappings.Client.Available { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId, clientId: clientId) }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.organizations.groups.roleMappings.clients.available.list(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, clientId: self.clientId)
    }
}
