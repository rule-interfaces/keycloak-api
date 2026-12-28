public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct ClientAuthenticatorProviders: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var clientAuthenticatorProviders: Keycloak.Path.Realm.Authentication.ClientAuthenticatorProviders { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.ClientAuthenticatorProviders {
    public func list() async throws(Keycloak.Failure) -> [JSON] { try await self.contract.realms.authentication.clientAuthenticatorProviders.list(realm: self.realmHeld) }
}
