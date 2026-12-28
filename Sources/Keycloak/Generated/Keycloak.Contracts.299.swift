import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct OfflineSessionsStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.User {
    public func offlineSessions(_ clientUuid: String) -> Keycloak.Path.Realm.User.OfflineSessionsStep { .init(contract: contract, realmHeld: realmHeld, userId: userId, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.User.OfflineSessionsStep {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.UserSessionRepresentation] {
        try await self.contract.realms.users.offlineSessions.list(realm: self.realmHeld, userId: self.userId, clientUuid: self.clientUuid)
    }
}
