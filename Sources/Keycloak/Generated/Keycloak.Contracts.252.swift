import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Role {
    public struct Composites: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Role {
    public var composites: Keycloak.Path.Realm.Role.Composites { .init(contract: contract, realmHeld: realmHeld, roleName: roleName) }
}

extension Keycloak.Path.Realm.Role.Composites {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] { try await self.contract.realms.roles.composites.list(realm: self.realmHeld, roleName: self.roleName) }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.roles.composites.create(realm: self.realmHeld, roleName: self.roleName, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.roles.composites.delete(realm: self.realmHeld, roleName: self.roleName, request)
    }
}
