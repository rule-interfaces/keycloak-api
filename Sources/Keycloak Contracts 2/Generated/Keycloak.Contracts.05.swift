import Coder_Macros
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permission: Permission.Interface, Sendable {
        public protocol Interface {
            var evaluate: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate { get }
            var providers: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers { get }
            var search: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search { get }
            func list(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Request.ListQuery
            ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Keycloak.AbstractPolicyRepresentation]?>
            func create(realm: String, clientUuid: String, _ request: JSON) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/permission"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<[Keycloak.AbstractPolicyRepresentation].Codec>>>, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON([Keycloak.AbstractPolicyRepresentation].coder))), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/permission"
        HTTP.Body.json(JSON.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var first: Int32?
        public var max: Int32?
        public var name: String?
        public var owner: String?
        public var permission: Bool?
        @Named("policyId")
        public var policyId: String?
        public var resource: String?
        @Named("resourceType")
        public var resourceType: String?
        public var scope: String?
        public var type: String?

        public init(
            fields: String? = nil,
            first: Int32? = nil,
            max: Int32? = nil,
            name: String? = nil,
            owner: String? = nil,
            permission: Bool? = nil,
            policyId: String? = nil,
            resource: String? = nil,
            resourceType: String? = nil,
            scope: String? = nil,
            type: String? = nil
        ) {
            self.fields = fields
            self.first = first
            self.max = max
            self.name = name
            self.owner = owner
            self.permission = permission
            self.policyId = policyId
            self.resource = resource
            self.resourceType = resourceType
            self.scope = scope
            self.type = type
        }
    }
}
