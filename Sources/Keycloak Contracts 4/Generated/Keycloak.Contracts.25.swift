public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendVerifyEmail: SendVerifyEmail.Interface, Sendable {
        public protocol Interface {
            func send(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.SendVerifyEmail.Request.SendQuery) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.SendVerifyEmail: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.SendVerifyEmail.Send: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "send-verify-email"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.SendVerifyEmail.Request.SendQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.SendVerifyEmail {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.SendVerifyEmail.Request {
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
