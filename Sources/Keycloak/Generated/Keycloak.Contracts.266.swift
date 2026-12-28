import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm.RoleById.Management {
    public var permissions: Keycloak.Path.Realm.RoleById.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}

extension Keycloak.Path.Realm.RoleById.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.rolesById.management.permissions.get(realm: self.realmHeld, roleId: self.roleId)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.rolesById.management.permissions.replace(
            realm: self.realmHeld,
            roleId: self.roleId,
            KeycloakContracts3.Realms.RolesById.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
