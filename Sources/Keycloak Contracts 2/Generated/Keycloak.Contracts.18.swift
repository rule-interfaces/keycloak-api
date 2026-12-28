import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scope: Scope.Interface, Sendable {
        public protocol Interface {
            var search: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search { get }
            var permissions: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions { get }
            var resources: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Resources { get }
            func list(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.ScopeRepresentation]
            func create(
                realm: String,
                clientUuid: String,
                _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Create
            ) async throws(Keycloak.Failure) -> Keycloak.ScopeRepresentation
            func get(realm: String, clientUuid: String, scopeId: String) async throws(Keycloak.Failure) -> Keycloak.ScopeRepresentation
            func replace(realm: String, clientUuid: String, scopeId: String, _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, scopeId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/clients/{}/authz/resource-server/scope/search")
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        \.scopeId
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        \.scopeId
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/scope"
        \.scopeId
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var first: Int32?
        public var max: Int32?
        public var name: String?
        @Named("scopeId")
        public var scopeId: String?

        public init(first: Int32? = nil, max: Int32? = nil, name: String? = nil, scopeId: String? = nil) {
            self.first = first
            self.max = max
            self.name = name
            self.scopeId = scopeId
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("iconUri")
        public var iconUri: String?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var resources: [Keycloak.ResourceRepresentation]?
        @Named("displayName")
        public var displayName: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            iconUri: String? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            displayName: String? = nil
        ) {
            self.id = id
            self.name = name
            self.iconUri = iconUri
            self.policies = policies
            self.resources = resources
            self.displayName = displayName
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("iconUri")
        public var iconUri: String?
        public var policies: [Keycloak.PolicyRepresentation]?
        public var resources: [Keycloak.ResourceRepresentation]?
        @Named("displayName")
        public var displayName: String?

        public init(
            id: String? = nil,
            name: String? = nil,
            iconUri: String? = nil,
            policies: [Keycloak.PolicyRepresentation]? = nil,
            resources: [Keycloak.ResourceRepresentation]? = nil,
            displayName: String? = nil
        ) {
            self.id = id
            self.name = name
            self.iconUri = iconUri
            self.policies = policies
            self.resources = resources
            self.displayName = displayName
        }
    }
}
