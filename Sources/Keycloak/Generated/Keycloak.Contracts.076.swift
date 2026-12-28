import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Localization {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let locale: String
        package let key: String
    }
}

extension Keycloak.Path.Realm.Localization {
    public func callAsFunction(_ locale: String, _ key: String) -> Keycloak.Path.Realm.Localization.Item { .init(contract: contract, realmHeld: realmHeld, locale: locale, key: key) }
}

extension Keycloak.Path.Realm.Localization.Item {
    public func get() async throws(Keycloak.Failure) -> String { try await self.contract.realms.localization.get(realm: self.realmHeld, locale: self.locale, key: self.key) }

    public func replace(_ request: String) async throws(Keycloak.Failure) { try await self.contract.realms.localization.replace(realm: self.realmHeld, locale: self.locale, key: self.key, request) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.localization.delete(realm: self.realmHeld, locale: self.locale, key: self.key) }
}
