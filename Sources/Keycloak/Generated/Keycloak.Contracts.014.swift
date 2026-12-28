import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.Config {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Authentication.Config {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.Authentication.Config.Item { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.Authentication.Config.Item {
    public func get() async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigRepresentation { try await self.contract.realms.authentication.config.get(realm: self.realmHeld, id: self.id) }

    public func replace(id: String? = nil, alias: String? = nil, config: [String: String]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.config.replace(
            realm: self.realmHeld,
            id: self.id,
            KeycloakContracts1.Realms.Authentication.Config.Request.Replace(id: id, alias: alias, config: config)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.config.delete(realm: self.realmHeld, id: self.id) }
}
