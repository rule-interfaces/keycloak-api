import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct UsersManagementPermissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var usersManagementPermissions: Keycloak.Path.Realm.UsersManagementPermissions { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.UsersManagementPermissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference { try await self.contract.realms.usersManagementPermissions.get(realm: self.realmHeld) }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.usersManagementPermissions.replace(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.UsersManagementPermissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
