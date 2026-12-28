public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct AuthenticatorProviders: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var authenticatorProviders: Keycloak.Path.Realm.Authentication.AuthenticatorProviders { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.AuthenticatorProviders {
    public func list() async throws(Keycloak.Failure) -> [JSON] { try await self.contract.realms.authentication.authenticatorProviders.list(realm: self.realmHeld) }
}
