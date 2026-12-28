import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings {
    public func client(_ clientId: String) -> Keycloak.Path.Realm.User.RoleMappings.Client { .init(contract: contract, realmHeld: realmHeld, userId: userId, clientId: clientId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.users.roleMappings.clients.list(realm: self.realmHeld, userId: self.userId, clientId: self.clientId)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.roleMappings.clients.create(realm: self.realmHeld, userId: self.userId, clientId: self.clientId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.roleMappings.clients.delete(realm: self.realmHeld, userId: self.userId, clientId: self.clientId, request)
    }
}
