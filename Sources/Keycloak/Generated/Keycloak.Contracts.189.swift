import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct ServiceAccountUser: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var serviceAccountUser: Keycloak.Path.Realm.Client.ServiceAccountUser { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ServiceAccountUser {
    public func get() async throws(Keycloak.Failure) -> Keycloak.UserRepresentation {
        try await self.contract.realms.clients.serviceAccountUser.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
