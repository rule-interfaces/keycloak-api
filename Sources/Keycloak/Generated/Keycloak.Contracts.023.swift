import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct UnregisteredRequiredActions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var unregisteredRequiredActions: Keycloak.Path.Realm.Authentication.UnregisteredRequiredActions { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.UnregisteredRequiredActions {
    public func list() async throws(Keycloak.Failure) -> [[String: String]] { try await self.contract.realms.authentication.unregisteredRequiredActions.list(realm: self.realmHeld) }
}
