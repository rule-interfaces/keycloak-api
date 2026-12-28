public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import JSON
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct ImportConfig: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public var importConfig: Keycloak.Path.Realm.IdentityProvider.ImportConfig { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.IdentityProvider.ImportConfig {
    public func create(_ request: JSON) async throws(Keycloak.Failure) -> [String: String] { try await self.contract.realms.identityProvider.importConfig.create(realm: self.realmHeld, request) }

    public func createMultipart(file: HTTP.Body.Multipart.File, providerId: String) async throws(Keycloak.Failure) -> [String: String] {
        try await self.contract.realms.identityProvider.importConfig.createMultipart(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request.CreateMultipart(file: file, providerId: providerId)
        )
    }
}
