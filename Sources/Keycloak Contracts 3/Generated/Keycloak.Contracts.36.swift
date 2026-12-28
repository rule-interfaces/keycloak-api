import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Children: Children.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                orgId: String,
                groupId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Groups.Children.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
            func create(
                realm: String,
                orgId: String,
                groupId: String,
                _ request: KeycloakContracts3.Realms.Organizations.Groups.Children.Request.Create
            ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Children: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Groups.Children.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/{}/groups/group-by-path/{}")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "children"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Groups.Children.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Children.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "children"
        HTTP.Body.json(KeycloakContracts3.Realms.Organizations.Groups.Children.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Children {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Groups.Children.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var exact: Bool?
        public var first: Int32?
        public var max: Int32?
        public var search: String?
        @Named("subGroupsCount")
        public var subGroupsCount: Bool?

        public init(exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil, subGroupsCount: Bool? = nil) {
            self.exact = exact
            self.first = first
            self.max = max
            self.search = search
            self.subGroupsCount = subGroupsCount
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Children.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var path: String?
        @Named("parentId")
        public var parentId: String?
        @Named("subGroupCount")
        public var subGroupCount: Int64?
        @Named("subGroups")
        public var subGroups: [Keycloak.GroupRepresentation]?
        public var attributes: [String: [String]]?
        @Named("realmRoles")
        public var realmRoles: [String]?
        @Named("clientRoles")
        public var clientRoles: [String: [String]]?
        public var access: [String: Bool]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            path: String? = nil,
            parentId: String? = nil,
            subGroupCount: Int64? = nil,
            subGroups: [Keycloak.GroupRepresentation]? = nil,
            attributes: [String: [String]]? = nil,
            realmRoles: [String]? = nil,
            clientRoles: [String: [String]]? = nil,
            access: [String: Bool]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.path = path
            self.parentId = parentId
            self.subGroupCount = subGroupCount
            self.subGroups = subGroups
            self.attributes = attributes
            self.realmRoles = realmRoles
            self.clientRoles = clientRoles
            self.access = access
        }
    }
}
