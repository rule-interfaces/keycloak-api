import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings {
    public var realm: Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, groupId: groupId) }
}

extension Keycloak.Path.Realm.Organization.Group.RoleMappings.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.organizations.groups.roleMappings.realm.list(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.roleMappings.realm.create(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.groups.roleMappings.realm.delete(realm: self.realmHeld, orgId: self.orgId, groupId: self.groupId, request)
    }
}
