public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.Request.ListQuery
            ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Keycloak.ScopeRepresentation]?>
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope/search"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<[Keycloak.ScopeRepresentation].Codec>>>, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON([Keycloak.ScopeRepresentation].coder))), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}
