import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group.RoleMappings.Client {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Client {
    public var composite: Keycloak.Path.Realm.Group.RoleMappings.Client.Composite { .init(contract: contract, realmHeld: realmHeld, groupId: groupId, clientId: clientId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings.Client.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.groups.roleMappings.clients.composite.list(
            realm: self.realmHeld,
            groupId: self.groupId,
            clientId: self.clientId,
            KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
