import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct OfflineSessionCount: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var offlineSessionCount: Keycloak.Path.Realm.Client.OfflineSessionCount { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.OfflineSessionCount {
    public func get() async throws(Keycloak.Failure) -> [String: Int64] { try await self.contract.realms.clients.offlineSessionCount.get(realm: self.realmHeld, clientUuid: self.clientUuid) }
}
