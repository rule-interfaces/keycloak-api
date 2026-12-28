import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings.Client {
    public struct Composite: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings.Client {
    public var composite: Keycloak.Path.Realm.User.RoleMappings.Client.Composite { .init(contract: contract, realmHeld: realmHeld, userId: userId, clientId: clientId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Client.Composite {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.users.roleMappings.clients.composite.list(
            realm: self.realmHeld,
            userId: self.userId,
            clientId: self.clientId,
            KeycloakContracts4.Realms.Users.RoleMappings.Clients.Composite.Request.ListQuery(briefRepresentation: briefRepresentation)
        )
    }
}
