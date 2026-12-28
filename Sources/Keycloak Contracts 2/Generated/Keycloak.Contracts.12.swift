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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                resourceId: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.PolicyRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        \.resourceId
        "permissions"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("_id")
        public var id: String?
        public var deep: Bool?
        @Named("exactName")
        public var exactName: Bool?
        public var first: Int32?
        @Named("matchingUri")
        public var matchingUri: Bool?
        public var max: Int32?
        public var name: String?
        public var owner: String?
        public var scope: String?
        public var type: String?
        public var uri: String?

        public init(
            id: String? = nil,
            deep: Bool? = nil,
            exactName: Bool? = nil,
            first: Int32? = nil,
            matchingUri: Bool? = nil,
            max: Int32? = nil,
            name: String? = nil,
            owner: String? = nil,
            scope: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.id = id
            self.deep = deep
            self.exactName = exactName
            self.first = first
            self.matchingUri = matchingUri
            self.max = max
            self.name = name
            self.owner = owner
            self.scope = scope
            self.type = type
            self.uri = uri
        }
    }
}
