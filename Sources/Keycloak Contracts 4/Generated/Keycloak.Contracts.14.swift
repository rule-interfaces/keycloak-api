import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var count: KeycloakContracts4.Realms.Users.Groups.Count { get }
            func list(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.Groups.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
            func add(realm: String, userId: String, groupId: String) async throws(Keycloak.Failure)
            func delete(realm: String, userId: String, groupId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.Groups: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "groups"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.Groups.Request.ListQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.Groups.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "groups"
        \.groupId
    }
}

extension KeycloakContracts4.Realms.Users.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "groups"
        \.groupId
    }
}

extension KeycloakContracts4.Realms.Users.Groups {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var first: Int32?
        public var max: Int32?
        public var search: String?

        public init(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) {
            self.briefRepresentation = briefRepresentation
            self.first = first
            self.max = max
            self.search = search
        }
    }
}
