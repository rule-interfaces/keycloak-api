import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider.Instance.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Management {
    public var permissions: Keycloak.Path.Realm.IdentityProvider.Instance.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.identityProvider.instances.management.permissions.get(realm: self.realmHeld, alias: self.alias)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.identityProvider.instances.management.permissions.replace(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
