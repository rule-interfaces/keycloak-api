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
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, _ query: KeycloakContracts4.Realms.Users.Count.Request.GetQuery) async throws(Keycloak.Failure) -> Int32
        }
    }
}

extension KeycloakContracts4.Realms.Users.Count: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users/count"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.Count.Request.GetQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.Count {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("createdAfter")
        public var createdAfter: String?
        @Named("createdBefore")
        public var createdBefore: String?
        public var email: String?
        @Named("emailVerified")
        public var emailVerified: Bool?
        public var enabled: Bool?
        public var exact: Bool?
        @Named("firstName")
        public var firstName: String?
        @Named("idpAlias")
        public var idpAlias: String?
        @Named("idpUserId")
        public var idpUserId: String?
        @Named("lastName")
        public var lastName: String?
        public var q: String?
        public var search: String?
        public var username: String?

        public init(
            createdAfter: String? = nil,
            createdBefore: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            enabled: Bool? = nil,
            exact: Bool? = nil,
            firstName: String? = nil,
            idpAlias: String? = nil,
            idpUserId: String? = nil,
            lastName: String? = nil,
            q: String? = nil,
            search: String? = nil,
            username: String? = nil
        ) {
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.email = email
            self.emailVerified = emailVerified
            self.enabled = enabled
            self.exact = exact
            self.firstName = firstName
            self.idpAlias = idpAlias
            self.idpUserId = idpUserId
            self.lastName = lastName
            self.q = q
            self.search = search
            self.username = username
        }
    }
}
