public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String, attr: String) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation
            func download(realm: String, clientUuid: String, attr: String, _ request: KeycloakContracts2.Realms.Clients.Certificates.Request.Download) async throws(Keycloak.Failure) -> [Byte]
            func generate(realm: String, clientUuid: String, attr: String) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation
            func generateAndDownload(
                realm: String,
                clientUuid: String,
                attr: String,
                _ request: KeycloakContracts2.Realms.Clients.Certificates.Request.GenerateAndDownload
            ) async throws(Keycloak.Failure) -> [Byte]
            func upload(
                realm: String,
                clientUuid: String,
                attr: String,
                _ request: KeycloakContracts2.Realms.Clients.Certificates.Request.Upload
            ) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation
            func uploadCertificate(
                realm: String,
                clientUuid: String,
                attr: String,
                _ request: KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate
            ) async throws(Keycloak.Failure) -> Keycloak.CertificateRepresentation
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Download: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
        "download"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Certificates.Request.Download.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Generate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
        "generate"
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.GenerateAndDownload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
        "generate-and-download"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Certificates.Request.GenerateAndDownload.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Upload: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
        "upload"
        HTTP.Body.multipart(KeycloakContracts2.Realms.Clients.Certificates.Request.Upload.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.UploadCertificate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "certificates"
        \.attr
        "upload-certificate"
        HTTP.Body.multipart(KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Download: Hashable, Sendable, JSON.Coded {
        @Named("realmCertificate")
        public var realmCertificate: Bool?
        @Named("storePassword")
        public var storePassword: String?
        @Named("keyPassword")
        public var keyPassword: String?
        @Named("keyAlias")
        public var keyAlias: String?
        @Named("realmAlias")
        public var realmAlias: String?
        public var format: String?
        @Named("keySize")
        public var keySize: Int32?
        public var validity: Int32?

        public init(
            realmCertificate: Bool? = nil,
            storePassword: String? = nil,
            keyPassword: String? = nil,
            keyAlias: String? = nil,
            realmAlias: String? = nil,
            format: String? = nil,
            keySize: Int32? = nil,
            validity: Int32? = nil
        ) {
            self.realmCertificate = realmCertificate
            self.storePassword = storePassword
            self.keyPassword = keyPassword
            self.keyAlias = keyAlias
            self.realmAlias = realmAlias
            self.format = format
            self.keySize = keySize
            self.validity = validity
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateAndDownload: Hashable, Sendable, JSON.Coded {
        @Named("realmCertificate")
        public var realmCertificate: Bool?
        @Named("storePassword")
        public var storePassword: String?
        @Named("keyPassword")
        public var keyPassword: String?
        @Named("keyAlias")
        public var keyAlias: String?
        @Named("realmAlias")
        public var realmAlias: String?
        public var format: String?
        @Named("keySize")
        public var keySize: Int32?
        public var validity: Int32?

        public init(
            realmCertificate: Bool? = nil,
            storePassword: String? = nil,
            keyPassword: String? = nil,
            keyAlias: String? = nil,
            realmAlias: String? = nil,
            format: String? = nil,
            keySize: Int32? = nil,
            validity: Int32? = nil
        ) {
            self.realmCertificate = realmCertificate
            self.storePassword = storePassword
            self.keyPassword = keyPassword
            self.keyAlias = keyAlias
            self.realmAlias = realmAlias
            self.format = format
            self.keySize = keySize
            self.validity = validity
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Request {
    public struct Upload: Hashable, Sendable, HTTP.Body.Multipart.Upload {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request {
    public struct UploadCertificate: Hashable, Sendable, HTTP.Body.Multipart.Upload {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.Download: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "realmCertificate": realmCertificate as Any,
                "storePassword": storePassword.map { _ in "hidden" } as Any,
                "keyPassword": keyPassword.map { _ in "hidden" } as Any,
                "keyAlias": keyAlias as Any,
                "realmAlias": realmAlias as Any,
                "format": format as Any,
                "keySize": keySize as Any,
                "validity": validity as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Request.GenerateAndDownload: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "realmCertificate": realmCertificate as Any,
                "storePassword": storePassword.map { _ in "hidden" } as Any,
                "keyPassword": keyPassword.map { _ in "hidden" } as Any,
                "keyAlias": keyAlias as Any,
                "realmAlias": realmAlias as Any,
                "format": format as Any,
                "keySize": keySize as Any,
                "validity": validity as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension KeycloakContracts2.Realms.Clients.Certificates.Request.Upload.Values: Swift.CustomReflectable {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.Upload {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.Upload {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.Upload: Swift.CustomReflectable {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate.Values: Swift.CustomReflectable {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate {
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

extension KeycloakContracts2.Realms.Clients.Certificates.Request.UploadCertificate: Swift.CustomReflectable {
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
