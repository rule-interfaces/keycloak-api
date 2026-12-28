import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Localization: Localization.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [String]
            func get(realm: String, locale: String, _ query: KeycloakContracts3.Realms.Localization.Request.GetRealmLocaleQuery) async throws(Keycloak.Failure) -> [String: String]
            func update(realm: String, locale: String, _ request: [String: String]) async throws(Keycloak.Failure)
            func delete(realm: String, locale: String) async throws(Keycloak.Failure)
            func get(realm: String, locale: String, key: String) async throws(Keycloak.Failure) -> String
            func replace(realm: String, locale: String, key: String, _ request: String) async throws(Keycloak.Failure)
            func delete(realm: String, locale: String, key: String) async throws(Keycloak.Failure)
            func updateMultipart(realm: String, locale: String, _ request: KeycloakContracts3.Realms.Localization.Request.UpdateMultipart) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Localization: HTTP.Interface {}

extension KeycloakContracts3.Realms.Localization.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "localization"
    }
}

extension KeycloakContracts3.Realms.Localization.GetRealmLocaleQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "localization"
        \.locale
        HTTP.Query.form(KeycloakContracts3.Realms.Localization.Request.GetRealmLocaleQuery.self)
    }
}

extension KeycloakContracts3.Realms.Localization.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "localization"
        \.locale
        HTTP.Body.json([String: String].self)
    }
}

extension KeycloakContracts3.Realms.Localization.DeleteRealmLocale: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "localization"
        \.locale
    }
}

extension KeycloakContracts3.Realms.Localization.GetRealmLocaleKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "localization"
        \.locale
        \.key
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts3.Realms.Localization.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "localization"
        \.locale
        \.key
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}

extension KeycloakContracts3.Realms.Localization.DeleteRealmLocaleKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "localization"
        \.locale
        \.key
    }
}

extension KeycloakContracts3.Realms.Localization.UpdateMultipart: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "localization"
        \.locale
        HTTP.Body.multipart(KeycloakContracts3.Realms.Localization.Request.UpdateMultipart.self)
    }
}

extension KeycloakContracts3.Realms.Localization {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Localization.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetRealmLocaleQuery: Hashable, Sendable, Form.Coded {
        @Named("useRealmDefaultLocaleFallback")
        public var useRealmDefaultLocaleFallback: Bool?

        public init(useRealmDefaultLocaleFallback: Bool? = nil) {
            self.useRealmDefaultLocaleFallback = useRealmDefaultLocaleFallback
        }
    }
}

extension KeycloakContracts3.Realms.Localization.Request {
    public struct UpdateMultipart: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension KeycloakContracts3.Realms.Localization.Request.UpdateMultipart {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension KeycloakContracts3.Realms.Localization.Request.UpdateMultipart {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
