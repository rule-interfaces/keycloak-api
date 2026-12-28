public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Request.GetQuery
            ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Keycloak.AbstractPolicyRepresentation?>
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/permission/search"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Keycloak.AbstractPolicyRepresentation.Codec>>>, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Keycloak.AbstractPolicyRepresentation.coder))), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var name: String?

        public init(fields: String? = nil, name: String? = nil) {
            self.fields = fields
            self.name = name
        }
    }
}
