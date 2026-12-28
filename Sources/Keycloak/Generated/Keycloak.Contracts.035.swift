import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.RequiredAction {
    public struct ConfigDescription: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.Authentication.RequiredAction {
    public var configDescription: Keycloak.Path.Realm.Authentication.RequiredAction.ConfigDescription { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.Authentication.RequiredAction.ConfigDescription {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RequiredActionConfigInfoRepresentation {
        try await self.contract.realms.authentication.requiredActions.configDescription.get(realm: self.realmHeld, alias: self.alias)
    }
}
