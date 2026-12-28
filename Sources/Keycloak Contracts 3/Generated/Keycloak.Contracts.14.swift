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
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImportConfig: ImportConfig.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, _ request: JSON) async throws(Keycloak.Failure) -> [String: String]
            func createMultipart(realm: String, _ request: KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request.CreateMultipart) async throws(Keycloak.Failure) -> [String: String]
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "identity-provider/import-config"
        HTTP.Body.json(JSON.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig.CreateMultipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "identity-provider/import-config"
        HTTP.Body.multipart(KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request.CreateMultipart.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig {
    public enum Request {}
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request {
    public struct CreateMultipart: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var providerId: String

        public init(file: HTTP.Body.Multipart.File, providerId: String) {
            self.file = file
            self.providerId = providerId
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request.CreateMultipart {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, providerId: values.providerId)
    }

    public var values: Values { .init(providerId: providerId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.ImportConfig.Request.CreateMultipart {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("providerId")
        public var providerId: String

        public init(providerId: String) {
            self.providerId = providerId
        }
    }
}
