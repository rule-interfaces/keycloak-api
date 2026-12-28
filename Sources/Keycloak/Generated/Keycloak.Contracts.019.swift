public import JSON
import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct FormProviders: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var formProviders: Keycloak.Path.Realm.Authentication.FormProviders { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.FormProviders {
    public func list() async throws(Keycloak.Failure) -> [JSON] { try await self.contract.realms.authentication.formProviders.list(realm: self.realmHeld) }
}
