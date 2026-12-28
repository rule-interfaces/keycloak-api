import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct RegisterRequiredAction: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var registerRequiredAction: Keycloak.Path.Realm.Authentication.RegisterRequiredAction { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.RegisterRequiredAction {
    public func create(_ request: [String: String]) async throws(Keycloak.Failure) { try await self.contract.realms.authentication.registerRequiredAction.create(realm: self.realmHeld, request) }
}
