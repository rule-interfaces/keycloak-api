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

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OfflineSessions: OfflineSessions.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.OfflineSessions.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.UserSessionRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.OfflineSessions: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.OfflineSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "offline-sessions"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.OfflineSessions.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.OfflineSessions {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.OfflineSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var first: Int32?
        public var max: Int32?

        public init(first: Int32? = nil, max: Int32? = nil) {
            self.first = first
            self.max = max
        }
    }
}
