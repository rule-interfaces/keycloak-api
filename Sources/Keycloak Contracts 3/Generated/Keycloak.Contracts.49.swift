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

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var count: KeycloakContracts3.Realms.Organizations.Count { get }
            var members: KeycloakContracts3.Realms.Organizations.Members { get }
            var groups: KeycloakContracts3.Realms.Organizations.Groups { get }
            var identityProviders: KeycloakContracts3.Realms.Organizations.IdentityProviders { get }
            var invitations: KeycloakContracts3.Realms.Organizations.Invitations { get }
            func list(realm: String, _ query: KeycloakContracts3.Realms.Organizations.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation]
            func create(realm: String, _ request: KeycloakContracts3.Realms.Organizations.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, orgId: String) async throws(Keycloak.Failure) -> Keycloak.OrganizationRepresentation
            func replace(realm: String, orgId: String, _ request: KeycloakContracts3.Realms.Organizations.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, orgId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        HTTP.Body.json(KeycloakContracts3.Realms.Organizations.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/count")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
    }
}

extension KeycloakContracts3.Realms.Organizations.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        HTTP.Body.json(KeycloakContracts3.Realms.Organizations.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
    }
}

extension KeycloakContracts3.Realms.Organizations {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var exact: Bool?
        public var first: Int32?
        @Named("identityProvider")
        public var identityProvider: String?
        public var max: Int32?
        public var q: String?
        public var search: String?

        public init(briefRepresentation: Bool? = nil, exact: Bool? = nil, first: Int32? = nil, identityProvider: String? = nil, max: Int32? = nil, q: String? = nil, search: String? = nil) {
            self.briefRepresentation = briefRepresentation
            self.exact = exact
            self.first = first
            self.identityProvider = identityProvider
            self.max = max
            self.q = q
            self.search = search
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var alias: String?
        public var enabled: Bool?
        public var description: String?
        @Named("redirectUrl")
        public var redirectUrl: String?
        public var attributes: [String: [String]]?
        public var domains: [Keycloak.OrganizationDomainRepresentation]?
        public var members: [Keycloak.MemberRepresentation]?
        @Named("identityProviders")
        public var identityProviders: [Keycloak.IdentityProviderRepresentation]?
        public var groups: [Keycloak.GroupRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            alias: String? = nil,
            enabled: Bool? = nil,
            description: String? = nil,
            redirectUrl: String? = nil,
            attributes: [String: [String]]? = nil,
            domains: [Keycloak.OrganizationDomainRepresentation]? = nil,
            members: [Keycloak.MemberRepresentation]? = nil,
            identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
            groups: [Keycloak.GroupRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.alias = alias
            self.enabled = enabled
            self.description = description
            self.redirectUrl = redirectUrl
            self.attributes = attributes
            self.domains = domains
            self.members = members
            self.identityProviders = identityProviders
            self.groups = groups
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var alias: String?
        public var enabled: Bool?
        public var description: String?
        @Named("redirectUrl")
        public var redirectUrl: String?
        public var attributes: [String: [String]]?
        public var domains: [Keycloak.OrganizationDomainRepresentation]?
        public var members: [Keycloak.MemberRepresentation]?
        @Named("identityProviders")
        public var identityProviders: [Keycloak.IdentityProviderRepresentation]?
        public var groups: [Keycloak.GroupRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            alias: String? = nil,
            enabled: Bool? = nil,
            description: String? = nil,
            redirectUrl: String? = nil,
            attributes: [String: [String]]? = nil,
            domains: [Keycloak.OrganizationDomainRepresentation]? = nil,
            members: [Keycloak.MemberRepresentation]? = nil,
            identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
            groups: [Keycloak.GroupRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.alias = alias
            self.enabled = enabled
            self.description = description
            self.redirectUrl = redirectUrl
            self.attributes = attributes
            self.domains = domains
            self.members = members
            self.identityProviders = identityProviders
            self.groups = groups
        }
    }
}
