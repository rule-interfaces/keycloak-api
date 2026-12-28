import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings {
    public struct Client: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings {
    public func client(_ clientId: String) -> Keycloak.Path.Realm.Group.RoleMappings.Client { .init(contract: contract, realmHeld: realmHeld, groupId: groupId, clientId: clientId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Client {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.groups.roleMappings.clients.list(realm: self.realmHeld, groupId: self.groupId, clientId: self.clientId)
    }

    public func create(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.groups.roleMappings.clients.create(realm: self.realmHeld, groupId: self.groupId, clientId: self.clientId, request)
    }

    public func delete(_ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure) {
        try await self.contract.realms.groups.roleMappings.clients.delete(realm: self.realmHeld, groupId: self.groupId, clientId: self.clientId, request)
    }
}
