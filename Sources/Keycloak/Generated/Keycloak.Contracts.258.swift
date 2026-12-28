import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role.Management {
    public var permissions: Keycloak.Path.Realm.Role.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.roles.management.permissions.get(realm: self.realmHeld, roleName: self.roleName)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.roles.management.permissions.replace(
            realm: self.realmHeld,
            roleName: self.roleName,
            KeycloakContracts3.Realms.Roles.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
