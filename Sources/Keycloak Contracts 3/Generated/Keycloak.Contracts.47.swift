import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProviders: IdentityProviders.Interface, Sendable {
        public protocol Interface {
            var groups: KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups { get }
            func list(realm: String, orgId: String) async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderRepresentation]
            func create(realm: String, orgId: String, _ request: String) async throws(Keycloak.Failure)
            func get(realm: String, orgId: String, alias: String) async throws(Keycloak.Failure) -> Keycloak.IdentityProviderRepresentation
            func replace(realm: String, orgId: String, alias: String, _ request: KeycloakContracts3.Realms.Organizations.IdentityProviders.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, orgId: String, alias: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
        HTTP.Body.json(String.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/members/{}/organizations")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
        \.alias
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
        \.alias
        HTTP.Body.json(KeycloakContracts3.Realms.Organizations.IdentityProviders.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
        \.alias
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("organizationId")
        public var organizationId: String?
        @Named("autoMembership")
        public var autoMembership: Bool?
        @Named("membershipType")
        public var membershipType: String?

        public init(organizationId: String? = nil, autoMembership: Bool? = nil, membershipType: String? = nil) {
            self.organizationId = organizationId
            self.autoMembership = autoMembership
            self.membershipType = membershipType
        }
    }
}
