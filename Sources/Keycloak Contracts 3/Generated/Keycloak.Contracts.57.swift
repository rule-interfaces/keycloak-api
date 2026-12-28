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
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var composites: KeycloakContracts3.Realms.Roles.Composites { get }
            var groups: KeycloakContracts3.Realms.Roles.Groups { get }
            var management: KeycloakContracts3.Realms.Roles.Management { get }
            var users: KeycloakContracts3.Realms.Roles.Users { get }
            func list(realm: String, _ query: KeycloakContracts3.Realms.Roles.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, _ request: KeycloakContracts3.Realms.Roles.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, roleName: String) async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation
            func replace(realm: String, roleName: String, _ request: KeycloakContracts3.Realms.Roles.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, roleName: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Roles: HTTP.Interface {}

extension KeycloakContracts3.Realms.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles"
        HTTP.Query.form(KeycloakContracts3.Realms.Roles.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "roles"
        HTTP.Body.json(KeycloakContracts3.Realms.Roles.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles"
        \.roleName
    }
}

extension KeycloakContracts3.Realms.Roles.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "roles"
        \.roleName
        HTTP.Body.json(KeycloakContracts3.Realms.Roles.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "roles"
        \.roleName
    }
}

extension KeycloakContracts3.Realms.Roles {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var first: Int32?
        public var max: Int32?
        public var search: String?

        public init(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) {
            self.briefRepresentation = briefRepresentation
            self.first = first
            self.max = max
            self.search = search
        }
    }
}

extension KeycloakContracts3.Realms.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        @Named("scopeParamRequired")
        public var scopeParamRequired: Bool?
        public var composite: Bool?
        public var composites: Keycloak.Composites?
        @Named("clientRole")
        public var clientRole: Bool?
        @Named("containerId")
        public var containerId: String?
        public var attributes: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            scopeParamRequired: Bool? = nil,
            composite: Bool? = nil,
            composites: Keycloak.Composites? = nil,
            clientRole: Bool? = nil,
            containerId: String? = nil,
            attributes: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.scopeParamRequired = scopeParamRequired
            self.composite = composite
            self.composites = composites
            self.clientRole = clientRole
            self.containerId = containerId
            self.attributes = attributes
        }
    }
}

extension KeycloakContracts3.Realms.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        @Named("scopeParamRequired")
        public var scopeParamRequired: Bool?
        public var composite: Bool?
        public var composites: Keycloak.Composites?
        @Named("clientRole")
        public var clientRole: Bool?
        @Named("containerId")
        public var containerId: String?
        public var attributes: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            scopeParamRequired: Bool? = nil,
            composite: Bool? = nil,
            composites: Keycloak.Composites? = nil,
            clientRole: Bool? = nil,
            containerId: String? = nil,
            attributes: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.scopeParamRequired = scopeParamRequired
            self.composite = composite
            self.composites = composites
            self.clientRole = clientRole
            self.containerId = containerId
            self.attributes = attributes
        }
    }
}
