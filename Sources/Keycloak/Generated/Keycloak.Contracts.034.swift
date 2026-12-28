import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.RequiredAction {
    public struct Config: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.Authentication.RequiredAction {
    public var config: Keycloak.Path.Realm.Authentication.RequiredAction.Config { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.Authentication.RequiredAction.Config {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RequiredActionConfigRepresentation {
        try await self.contract.realms.authentication.requiredActions.config.get(realm: self.realmHeld, alias: self.alias)
    }

    public func replace(config: [String: String]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.requiredActions.config.replace(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts1.Realms.Authentication.RequiredActions.Config.Request.Replace(config: config)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.requiredActions.config.delete(realm: self.realmHeld, alias: self.alias) }
}
