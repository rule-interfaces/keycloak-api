import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Management {
    public struct Permissions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Management {
    public var permissions: Keycloak.Path.Realm.Client.Management.Permissions { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Management.Permissions {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.clients.management.permissions.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func replace(enabled: Bool? = nil, resource: String? = nil, scopePermissions: [String: String]? = nil) async throws(Keycloak.Failure) -> Keycloak.ManagementPermissionReference {
        try await self.contract.realms.clients.management.permissions.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Management.Permissions.Request.Replace(enabled: enabled, resource: resource, scopePermissions: scopePermissions)
        )
    }
}
