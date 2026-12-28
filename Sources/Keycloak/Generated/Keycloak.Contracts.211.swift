import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group.Management {
    public var permissions: Keycloak.Path.Realm.Group.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.groups.management.permissions.get(realm: self.realmHeld, groupId: self.groupId)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.groups.management.permissions.replace(
            realm: self.realmHeld,
            groupId: self.groupId,
            KeycloakContracts3.Realms.Groups.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
