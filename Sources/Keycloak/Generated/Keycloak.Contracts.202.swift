import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client.Role.Management {
    public var permissions: Keycloak.Path.Realm.Client.Role.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}

extension Keycloak.Path.Realm.Client.Role.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.clients.roles.management.permissions.get(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.clients.roles.management.permissions.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            roleName: self.roleName,
            KeycloakContracts2.Realms.Clients.Roles.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
