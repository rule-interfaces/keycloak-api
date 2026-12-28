public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExecuteActionsEmail: ExecuteActionsEmail.Interface, Sendable {
        public protocol Interface {
            func send(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Request.SendQuery, _ request: [String]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.ExecuteActionsEmail: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Send: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "execute-actions-email"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Request.SendQuery.self)
        HTTP.Body.json([String].self)
    }
}

extension KeycloakContracts4.Realms.Users.ExecuteActionsEmail {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.ExecuteActionsEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SendQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var lifespan: Int32?
        public var redirectUri: String?

        public init(clientId: String? = nil, lifespan: Int32? = nil, redirectUri: String? = nil) {
            self.clientId = clientId
            self.lifespan = lifespan
            self.redirectUri = redirectUri
        }
    }
}
