import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Role: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm {
    public func role(_ roleName: String) -> Keycloak.Path.Realm.Role { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation { try await self.contract.realms.roles.get(realm: self.realmHeld, roleName: self.roleName) }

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
        try await self.contract.realms.roles.replace(
            realm: self.realmHeld,
            roleName: self.roleName,
            KeycloakContracts3.Realms.Roles.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.roles.delete(realm: self.realmHeld, roleName: self.roleName) }
}
