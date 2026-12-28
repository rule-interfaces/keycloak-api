import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById {
    public struct Composites: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm.RoleById {
    public var composites: Keycloak.Path.Realm.RoleById.Composites { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}

extension Keycloak.Path.Realm.RoleById.Composites {
    public func list(first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.rolesById.composites.list(
            realm: self.realmHeld,
            roleId: self.roleId,
            KeycloakContracts3.Realms.RolesById.Composites.Request.ListQuery(first: first, max: max, search: search)
        )
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.rolesById.composites.create(realm: self.realmHeld, roleId: self.roleId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.rolesById.composites.delete(realm: self.realmHeld, roleId: self.roleId, request)
    }
}
