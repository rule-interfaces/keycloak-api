import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct DefaultClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var defaultClientScopes: Keycloak.Path.Realm.Client.DefaultClientScopes { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.DefaultClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] {
        try await self.contract.realms.clients.defaultClientScopes.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
