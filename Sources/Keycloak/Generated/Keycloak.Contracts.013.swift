import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct Config: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var config: Keycloak.Path.Realm.Authentication.Config { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.Config {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.config.create(realm: self.realmHeld, KeycloakContracts1.Realms.Authentication.Config.Request.Create(id: id, alias: alias, config: config))
    }
}
