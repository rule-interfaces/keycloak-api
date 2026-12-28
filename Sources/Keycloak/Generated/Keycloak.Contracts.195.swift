import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Role: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client {
    public func role(_ roleName: String) -> Keycloak.Path.Realm.Client.Role { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}

extension Keycloak.Path.Realm.Client.Role {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation {
        try await self.contract.realms.clients.roles.get(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName)
    }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        scopeParamRequired: Bool? = nil,
        composite: Bool? = nil,
        composites: Keycloak.Composites? = nil,
        clientRole: Bool? = nil,
        containerId: String? = nil,
        attributes: [String: [String]]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.roles.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            roleName: self.roleName,
            KeycloakContracts2.Realms.Clients.Roles.Request.Replace(
                id: id,
                name: name,
                description: description,
                scopeParamRequired: scopeParamRequired,
                composite: composite,
                composites: composites,
                clientRole: clientRole,
                containerId: containerId,
                attributes: attributes
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clients.roles.delete(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName) }
}
