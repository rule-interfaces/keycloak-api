import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct AvailableClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var availableClientScopes: Keycloak.Path.Realm.Client.AvailableClientScopes { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.AvailableClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] {
        try await self.contract.realms.clients.availableClientScopes.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
