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
    public struct ResetPasswordEmail: ResetPasswordEmail.Interface, Sendable {
        public protocol Interface {
            func send(realm: String, userId: String, _ query: KeycloakContracts4.Realms.Users.ResetPasswordEmail.Request.SendQuery) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.ResetPasswordEmail: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.ResetPasswordEmail.Send: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "reset-password-email"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.ResetPasswordEmail.Request.SendQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.ResetPasswordEmail {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.ResetPasswordEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SendQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var redirectUri: String?

        public init(clientId: String? = nil, redirectUri: String? = nil) {
            self.clientId = clientId
            self.redirectUri = redirectUri
        }
    }
}
