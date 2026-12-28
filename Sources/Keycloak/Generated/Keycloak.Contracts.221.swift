public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Locale: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let locale: String
    }
}

extension Keycloak.Path.Realm {
    public func locale(_ locale: String) -> Keycloak.Path.Realm.Locale { .init(contract: contract, realmHeld: realmHeld, locale: locale) }
}

extension Keycloak.Path.Realm.Locale {
    public func get(useRealmDefaultLocaleFallback: Bool? = nil) async throws(Keycloak.Failure) -> [String: String] {
        try await self.contract.realms.localization.get(
            realm: self.realmHeld,
            locale: self.locale,
            KeycloakContracts3.Realms.Localization.Request.GetRealmLocaleQuery(useRealmDefaultLocaleFallback: useRealmDefaultLocaleFallback)
        )
    }

    public func update(_ request: [String: String]) async throws(Keycloak.Failure) { try await self.contract.realms.localization.update(realm: self.realmHeld, locale: self.locale, request) }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.localization.delete(realm: self.realmHeld, locale: self.locale) }

    public func updateMultipart(file: HTTP.Body.Multipart.File) async throws(Keycloak.Failure) {
        try await self.contract.realms.localization.updateMultipart(realm: self.realmHeld, locale: self.locale, KeycloakContracts3.Realms.Localization.Request.UpdateMultipart(file: file))
    }
}
