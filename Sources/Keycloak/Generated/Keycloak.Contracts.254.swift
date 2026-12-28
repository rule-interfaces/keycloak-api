import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role.Composites {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role.Composites {
    public var realm: Keycloak.Path.Realm.Role.Composites.Realm { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role.Composites.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] { try await self.contract.realms.roles.composites.realm.list(realm: self.realmHeld, roleName: self.roleName) }
}
