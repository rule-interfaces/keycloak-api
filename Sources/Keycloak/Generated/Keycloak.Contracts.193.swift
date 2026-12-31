public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Certificate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let attr: String
    }
}

extension Keycloak.Path.Realm.Client {
    public func certificate(_ attr: String) -> Keycloak.Path.Realm.Client.Certificate { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, attr: attr) }
}

extension Keycloak.Path.Realm.Client.Certificate {
    public func get() async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation {
        try await self.contract.realms.clients.certificates.get(realm: self.realmHeld, clientUuid: self.clientUuid, attr: self.attr)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func download(
        realmCertificate: Bool? = nil,
        storePassword: String? = nil,
        keyPassword: String? = nil,
        keyAlias: String? = nil,
        realmAlias: String? = nil,
        format: String? = nil,
        keySize: Int32? = nil,
        validity: Int32? = nil
    ) async throws(Keycloak.Failure) -> [Byte] {
        try await self.contract.realms.clients.certificates.download(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            attr: self.attr,
            KeycloakContracts2.Realms.Clients.Certificates.Request.Download(
                realmCertificate: realmCertificate,
                storePassword: storePassword,
                keyPassword: keyPassword,
                keyAlias: keyAlias,
                realmAlias: realmAlias,
                format: format,
                keySize: keySize,
                validity: validity
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func generate() async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation {
        try await self.contract.realms.clients.certificates.generate(realm: self.realmHeld, clientUuid: self.clientUuid, attr: self.attr)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func generateAndDownload(
        realmCertificate: Bool? = nil,
        storePassword: String? = nil,
        keyPassword: String? = nil,
        keyAlias: String? = nil,
        realmAlias: String? = nil,
        format: String? = nil,
        keySize: Int32? = nil,
        validity: Int32? = nil
    ) async throws(Keycloak.Failure) -> [Byte] {
        try await self.contract.realms.clients.certificates.generateAndDownload(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            attr: self.attr,
            KeycloakContracts2.Realms.Clients.Certificates.Request.GenerateAndDownload(
                realmCertificate: realmCertificate,
                storePassword: storePassword,
                keyPassword: keyPassword,
                keyAlias: keyAlias,
                realmAlias: realmAlias,
                format: format,
                keySize: keySize,
                validity: validity
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func upload(
        file: HTTP.Body.Multipart.File,
        keystoreFormat: String,
        keyAlias: String? = nil,
        keyPassword: String? = nil,
        storePassword: String? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation {
        try await self.contract.realms.clients.certificates.upload(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            attr: self.attr,
            KeycloakContracts2.Realms.Clients.Certificates.Request.Upload(file: file, keystoreFormat: keystoreFormat, keyAlias: keyAlias, keyPassword: keyPassword, storePassword: storePassword)
        )
    }

    public func uploadCertificate(
        file: HTTP.Body.Multipart.File,
        keystoreFormat: String,
        keyAlias: String? = nil,
        keyPassword: String? = nil,
        storePassword: String? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation {
        try await self.contract.realms.clients.certificates.uploadCertificate(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            attr: self.attr,
            KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate(
                file: file,
                keystoreFormat: keystoreFormat,
                keyAlias: keyAlias,
                keyPassword: keyPassword,
                storePassword: storePassword
            )
        )
    }
}
