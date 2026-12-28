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

extension KeycloakContracts4.Realms.Users.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.Groups.Count.Request.GetQuery) async throws(Keycloak.Failure) -> [String: Int64]
        }
    }
}

extension KeycloakContracts4.Realms.Users.Groups.Count: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Groups.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "groups/count"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.Groups.Count.Request.GetQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.Groups.Count {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.Groups.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var search: String?

        public init(search: String? = nil) {
            self.search = search
        }
    }
}
