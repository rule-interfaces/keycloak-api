import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientRegistrationPolicy {
    public struct Providers: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.ClientRegistrationPolicy {
    public var providers: Keycloak.Path.Realm.ClientRegistrationPolicy.Providers { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientRegistrationPolicy.Providers {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.ComponentTypeRepresentation] { try await self.contract.realms.clientRegistrationPolicy.providers.list(realm: self.realmHeld) }
}
