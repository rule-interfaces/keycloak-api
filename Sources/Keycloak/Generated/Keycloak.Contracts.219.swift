import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings.Client {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Client {
    public var available: Keycloak.Path.Realm.Group.RoleMappings.Client.Available { .init(contract: contract, realmHeld: realmHeld, groupId: groupId, clientId: clientId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Client.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.groups.roleMappings.clients.available.list(realm: self.realmHeld, groupId: self.groupId, clientId: self.clientId)
    }
}
