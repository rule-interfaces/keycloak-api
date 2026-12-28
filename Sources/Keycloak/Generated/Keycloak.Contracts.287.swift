import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.RoleMappings.Client {
    public struct Available: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let clientId: String
    }
}

extension Keycloak.Path.Realm.User.RoleMappings.Client {
    public var available: Keycloak.Path.Realm.User.RoleMappings.Client.Available { .init(contract: contract, realmHeld: realmHeld, userId: userId, clientId: clientId) }
}

extension Keycloak.Path.Realm.User.RoleMappings.Client.Available {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.users.roleMappings.clients.available.list(realm: self.realmHeld, userId: self.userId, clientId: self.clientId)
    }
}
