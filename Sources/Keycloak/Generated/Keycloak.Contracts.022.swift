import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct RequiredActions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var requiredActions: Keycloak.Path.Realm.Authentication.RequiredActions { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.RequiredActions {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.RequiredActionProviderRepresentation] { try await self.contract.realms.authentication.requiredActions.list(realm: self.realmHeld) }
}
