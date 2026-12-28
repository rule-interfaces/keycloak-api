import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct UserSessions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var userSessions: Keycloak.Path.Realm.Client.UserSessions { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.UserSessions {
    public func list(first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.UserSessionRepresentation] {
        try await self.contract.realms.clients.userSessions.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.UserSessions.Request.ListQuery(first: first, max: max)
        )
    }
}
