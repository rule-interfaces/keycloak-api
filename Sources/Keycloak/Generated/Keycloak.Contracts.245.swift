import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public func client(_ clientId: String) -> Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
        .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId, clientId: clientId)
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.organizations.groups.roleMappings.clients.list(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, clientId: self.clientId)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.roleMappings.clients.create(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, clientId: self.clientId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.roleMappings.clients.delete(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, clientId: self.clientId, request)
    }
}
