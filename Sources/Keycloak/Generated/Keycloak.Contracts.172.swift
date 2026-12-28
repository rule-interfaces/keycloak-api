import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct OptionalClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var optionalClientScopes: Keycloak.Path.Realm.Client.OptionalClientScopes { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.OptionalClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] {
        try await self.contract.realms.clients.optionalClientScopes.list(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
