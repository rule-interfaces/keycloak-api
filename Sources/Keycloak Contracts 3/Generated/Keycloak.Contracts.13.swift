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

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var count: KeycloakContracts3.Realms.Groups.Count { get }
            var children: KeycloakContracts3.Realms.Groups.Children { get }
            var management: KeycloakContracts3.Realms.Groups.Management { get }
            var members: KeycloakContracts3.Realms.Groups.Members { get }
            var roleMappings: KeycloakContracts3.Realms.Groups.RoleMappings { get }
            func list(realm: String, _ query: KeycloakContracts3.Realms.Groups.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
            func create(realm: String, _ request: KeycloakContracts3.Realms.Groups.Request.Create) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func get(realm: String, groupId: String) async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation
            func replace(realm: String, groupId: String, _ request: KeycloakContracts3.Realms.Groups.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, groupId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Groups: HTTP.Interface {}

extension KeycloakContracts3.Realms.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "groups"
        HTTP.Query.form(KeycloakContracts3.Realms.Groups.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "groups"
        HTTP.Body.json(KeycloakContracts3.Realms.Groups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts3.Realms.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/groups/count")
        "admin/realms"
        \.realm
        "groups"
        \.groupId
    }
}

extension KeycloakContracts3.Realms.Groups.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "groups"
        \.groupId
        HTTP.Body.json(KeycloakContracts3.Realms.Groups.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "groups"
        \.groupId
    }
}

extension KeycloakContracts3.Realms.Groups {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var exact: Bool?
        public var first: Int32?
        public var max: Int32?
        @Named("populateHierarchy")
        public var populateHierarchy: Bool?
        public var q: String?
        public var search: String?
        @Named("subGroupsCount")
        public var subGroupsCount: Bool?

        public init(
            briefRepresentation: Bool? = nil,
            exact: Bool? = nil,
            first: Int32? = nil,
            max: Int32? = nil,
            populateHierarchy: Bool? = nil,
            q: String? = nil,
            search: String? = nil,
            subGroupsCount: Bool? = nil
        ) {
            self.briefRepresentation = briefRepresentation
            self.exact = exact
            self.first = first
            self.max = max
            self.populateHierarchy = populateHierarchy
            self.q = q
            self.search = search
            self.subGroupsCount = subGroupsCount
        }
    }
}

extension KeycloakContracts3.Realms.Groups.Request {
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

extension KeycloakContracts3.Realms.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
