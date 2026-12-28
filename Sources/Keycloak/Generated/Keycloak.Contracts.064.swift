public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct UploadCertificate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public var uploadCertificate: Keycloak.Path.Realm.IdentityProvider.UploadCertificate { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.IdentityProvider.UploadCertificate {
    public func create(
        file: HTTP.Body.Multipart.File,
        keystoreFormat: String,
        keyAlias: String? = nil,
        keyPassword: String? = nil,
        storePassword: String? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation {
        try await self.contract.realms.identityProvider.uploadCertificate.create(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create(
                file: file,
                keystoreFormat: keystoreFormat,
                keyAlias: keyAlias,
                keyPassword: keyPassword,
                storePassword: storePassword
            )
        )
    }
}
