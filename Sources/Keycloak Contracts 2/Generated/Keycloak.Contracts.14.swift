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
    public struct Resource: Resource.Interface, Sendable {
        public protocol Interface {
            var search: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search { get }
            var attributes: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Attributes { get }
            var permissions: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions { get }
            var scopes: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Scopes { get }
            func list(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.ResourceRepresentation]
            func create(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.CreateQuery,
                _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create
            ) async throws(Keycloak.Failure) -> Keycloak.ResourceRepresentation
            func get(
                realm: String,
                clientUuid: String,
                resourceId: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.GetQuery
            ) async throws(Keycloak.Failure) -> Keycloak.ResourceRepresentation
            func replace(
                realm: String,
                clientUuid: String,
                resourceId: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ReplaceQuery,
                _ request: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace
            ) async throws(Keycloak.Failure)
            func delete(
                realm: String,
                clientUuid: String,
                resourceId: String,
                _ query: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.DeleteQuery
            ) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.CreateQuery.self)
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/clients/{}/authz/resource-server/resource/search")
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        \.resourceId
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.GetQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        \.resourceId
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.ReplaceQuery.self)
        HTTP.Body.json(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "authz/resource-server/resource"
        \.resourceId
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.DeleteQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        public var name: String?
        public var uris: [String]?
        public var type: String?
        public var scopes: [Keycloak.ScopeRepresentation]?
        public var iconUri: String?
        public var owner: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create.Owner?
        @Named("ownerManagedAccess")
        public var ownerManagedAccess: Bool?
        @Named("displayName")
        public var displayName: String?
        public var attributes: [String: [String]]?
        public var uri: String?
        @Named("scopesUma")
        public var scopesUma: [Keycloak.ScopeRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            uris: [String]? = nil,
            type: String? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            iconUri: String? = nil,
            owner: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create.Owner? = nil,
            ownerManagedAccess: Bool? = nil,
            displayName: String? = nil,
            attributes: [String: [String]]? = nil,
            uri: String? = nil,
            scopesUma: [Keycloak.ScopeRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.uris = uris
            self.type = type
            self.scopes = scopes
            self.iconUri = iconUri
            self.owner = owner
            self.ownerManagedAccess = ownerManagedAccess
            self.displayName = displayName
            self.attributes = attributes
            self.uri = uri
            self.scopesUma = scopesUma
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        public var name: String?
        public var uris: [String]?
        public var type: String?
        public var scopes: [Keycloak.ScopeRepresentation]?
        public var iconUri: String?
        public var owner: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace.Owner?
        @Named("ownerManagedAccess")
        public var ownerManagedAccess: Bool?
        @Named("displayName")
        public var displayName: String?
        public var attributes: [String: [String]]?
        public var uri: String?
        @Named("scopesUma")
        public var scopesUma: [Keycloak.ScopeRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            uris: [String]? = nil,
            type: String? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            iconUri: String? = nil,
            owner: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace.Owner? = nil,
            ownerManagedAccess: Bool? = nil,
            displayName: String? = nil,
            attributes: [String: [String]]? = nil,
            uri: String? = nil,
            scopesUma: [Keycloak.ScopeRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.uris = uris
            self.type = type
            self.scopes = scopes
            self.iconUri = iconUri
            self.owner = owner
            self.ownerManagedAccess = ownerManagedAccess
            self.displayName = displayName
            self.attributes = attributes
            self.uri = uri
            self.scopesUma = scopesUma
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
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

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
