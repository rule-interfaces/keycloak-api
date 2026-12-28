public import JSON
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct Provider: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let providerId: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public func provider(_ providerId: String) -> Keycloak.Path.Realm.IdentityProvider.Provider { .init(contract: contract, realmHeld: realmHeld, providerId: providerId) }
}

extension Keycloak.Path.Realm.IdentityProvider.Provider {
    public func get() async throws(Keycloak.Failure) -> JSON { try await self.contract.realms.identityProvider.providers.get(realm: self.realmHeld, providerId: self.providerId) }
}
