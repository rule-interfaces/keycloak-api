import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct OfflineSessions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var offlineSessions: Keycloak.Path.Realm.Client.OfflineSessions { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.OfflineSessions {
    public func list(first: Int32? = nil, max: Int32? = nil) async throws(Keycloak.Failure) -> [Keycloak.UserSessionRepresentation] {
        try await self.contract.realms.clients.offlineSessions.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.OfflineSessions.Request.ListQuery(first: first, max: max)
        )
    }
}
