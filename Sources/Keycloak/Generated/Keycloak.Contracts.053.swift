import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct DefaultOptionalClientScopes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var defaultOptionalClientScopes: Keycloak.Path.Realm.DefaultOptionalClientScopes { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.DefaultOptionalClientScopes {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ClientScopeRepresentation] { try await self.contract.realms.defaultOptionalClientScopes.list(realm: self.realmHeld) }
}
