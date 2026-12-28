import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadCertificate: UploadCertificate.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, _ request: KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "identity-provider/upload-certificate"
        HTTP.Body.multipart(KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate {
    public enum Request {}
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var keystoreFormat: String
        public var keyAlias: String?
        public var keyPassword: String?
        public var storePassword: String?

        public init(file: HTTP.Body.Multipart.File, keystoreFormat: String, keyAlias: String? = nil, keyPassword: String? = nil, storePassword: String? = nil) {
            self.file = file
            self.keystoreFormat = keystoreFormat
            self.keyAlias = keyAlias
            self.keyPassword = keyPassword
            self.storePassword = storePassword
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create.Values: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "keystoreFormat": keystoreFormat as Any,
                "keyAlias": keyAlias as Any,
                "keyPassword": keyPassword.map { _ in "hidden" } as Any,
                "storePassword": storePassword.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, keystoreFormat: values.keystoreFormat, keyAlias: values.keyAlias, keyPassword: values.keyPassword, storePassword: values.storePassword)
    }

    public var values: Values { .init(keystoreFormat: keystoreFormat, keyAlias: keyAlias, keyPassword: keyPassword, storePassword: storePassword) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("keystoreFormat")
        public var keystoreFormat: String
        @Named("keyAlias")
        public var keyAlias: String?
        @Named("keyPassword")
        public var keyPassword: String?
        @Named("storePassword")
        public var storePassword: String?

        public init(keystoreFormat: String, keyAlias: String? = nil, keyPassword: String? = nil, storePassword: String? = nil) {
            self.keystoreFormat = keystoreFormat
            self.keyAlias = keyAlias
            self.keyPassword = keyPassword
            self.storePassword = storePassword
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.UploadCertificate.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "file": file as Any,
                "keystoreFormat": keystoreFormat as Any,
                "keyAlias": keyAlias as Any,
                "keyPassword": keyPassword.map { _ in "hidden" } as Any,
                "storePassword": storePassword.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
