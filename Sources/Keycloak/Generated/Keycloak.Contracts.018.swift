public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct FormActionProviders: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var formActionProviders: Keycloak.Path.Realm.Authentication.FormActionProviders { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.FormActionProviders {
    public func list() async throws(Keycloak.Failure) -> [JSON] { try await self.contract.realms.authentication.formActionProviders.list(realm: self.realmHeld) }
}
