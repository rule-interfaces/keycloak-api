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
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var organizations: KeycloakContracts3.Realms.Organizations.Members.Organizations { get }
            var count: KeycloakContracts3.Realms.Organizations.Members.Count { get }
            var inviteExistingUser: KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser { get }
            var inviteUser: KeycloakContracts3.Realms.Organizations.Members.InviteUser { get }
            var groups: KeycloakContracts3.Realms.Organizations.Members.Groups { get }
            var membershipType: KeycloakContracts3.Realms.Organizations.Members.MembershipType { get }
            func list(realm: String, orgId: String, _ query: KeycloakContracts3.Realms.Organizations.Members.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.MemberRepresentation]
            func create(realm: String, orgId: String, _ request: String) async throws(Keycloak.Failure)
            func get(realm: String, orgId: String, memberId: String) async throws(Keycloak.Failure) -> Keycloak.MemberRepresentation
            func delete(realm: String, orgId: String, memberId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Members.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        HTTP.Body.json(String.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/members/{}/organizations", "admin/realms/{}/organizations/{}/members/count")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        \.memberId
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        \.memberId
    }
}

extension KeycloakContracts3.Realms.Organizations.Members {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var exact: Bool?
        public var first: Int32?
        public var max: Int32?
        @Named("membershipType")
        public var membershipType: String?
        public var search: String?

        public init(briefRepresentation: Bool? = nil, exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, membershipType: String? = nil, search: String? = nil) {
            self.briefRepresentation = briefRepresentation
            self.exact = exact
            self.first = first
            self.max = max
            self.membershipType = membershipType
            self.search = search
        }
    }
}
