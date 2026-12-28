import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct RoleById: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm {
    public func roleById(_ roleId: String) -> Keycloak.Path.Realm.RoleById { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}

extension Keycloak.Path.Realm.RoleById {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation { try await self.contract.realms.rolesById.get(realm: self.realmHeld, roleId: self.roleId) }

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
        try await self.contract.realms.rolesById.replace(
            realm: self.realmHeld,
            roleId: self.roleId,
            KeycloakContracts3.Realms.RolesById.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.rolesById.delete(realm: self.realmHeld, roleId: self.roleId) }
}
