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

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var composites: KeycloakContracts2.Realms.Clients.Roles.Composites { get }
            var groups: KeycloakContracts2.Realms.Clients.Roles.Groups { get }
            var management: KeycloakContracts2.Realms.Clients.Roles.Management { get }
            var users: KeycloakContracts2.Realms.Clients.Roles.Users { get }
            func list(realm: String, clientUuid: String, _ query: KeycloakContracts2.Realms.Clients.Roles.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, clientUuid: String, _ request: KeycloakContracts2.Realms.Clients.Roles.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, clientUuid: String, roleName: String) async throws(Keycloak.Failure) -> Keycloak.RoleRepresentation
            func replace(realm: String, clientUuid: String, roleName: String, _ request: KeycloakContracts2.Realms.Clients.Roles.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, roleName: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Roles: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Roles.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Roles.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Roles.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
    }
}

extension KeycloakContracts2.Realms.Clients.Roles {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Roles.Request {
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

extension KeycloakContracts2.Realms.Clients.Roles.Request {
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

extension KeycloakContracts2.Realms.Clients.Roles.Request {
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
