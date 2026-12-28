import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings {
    public struct Realm: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings {
    public var realm: Keycloak.Path.Realm.User.RoleMappings.Realm { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Realm {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] { try await self.contract.realms.users.roleMappings.realm.list(realm: self.realmHeld, userId: self.userId) }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.roleMappings.realm.create(realm: self.realmHeld, userId: self.userId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.roleMappings.realm.delete(realm: self.realmHeld, userId: self.userId, request)
    }
}
