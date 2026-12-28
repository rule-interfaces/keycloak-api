import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.RoleById.Composites {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleId: String
    }
}

extension Keycloak.Path.Realm.RoleById.Composites {
    public var realm: Keycloak.Path.Realm.RoleById.Composites.Realm { .init(contract: contract, realmHeld: realmHeld, roleId: roleId) }
}

extension Keycloak.Path.Realm.RoleById.Composites.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] { try await self.contract.realms.rolesById.composites.realm.list(realm: self.realmHeld, roleId: self.roleId) }
}
