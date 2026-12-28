import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Role {
    public struct Composites: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let roleName: String
    }
}

extension Keycloak.Path.Realm.Client.Role {
    public var composites: Keycloak.Path.Realm.Client.Role.Composites { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, roleName: roleName) }
}

extension Keycloak.Path.Realm.Client.Role.Composites {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.roles.composites.list(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.roles.composites.create(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.roles.composites.delete(realm: self.realmHeld, clientUuid: self.clientUuid, roleName: self.roleName, request)
    }
}
