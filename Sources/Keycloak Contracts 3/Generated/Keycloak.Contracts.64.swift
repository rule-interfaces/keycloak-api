import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func delete(realm: String, session: String, _ query: KeycloakContracts3.Realms.Sessions.Request.DeleteQuery) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Sessions: HTTP.Interface {}

extension KeycloakContracts3.Realms.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "sessions"
        \.session
        HTTP.Query.form(KeycloakContracts3.Realms.Sessions.Request.DeleteQuery.self)
    }
}

extension KeycloakContracts3.Realms.Sessions {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("isOffline")
        public var isOffline: Bool?

        public init(isOffline: Bool? = nil) {
            self.isOffline = isOffline
        }
    }
}
