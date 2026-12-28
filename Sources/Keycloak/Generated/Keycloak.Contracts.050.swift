import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct DefaultDefaultClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var defaultDefaultClientScopes: Keycloak.Path.Realm.DefaultDefaultClientScopes { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.DefaultDefaultClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] { try await self.contract.realms.defaultDefaultClientScopes.list(realm: self.realmHeld) }
}
