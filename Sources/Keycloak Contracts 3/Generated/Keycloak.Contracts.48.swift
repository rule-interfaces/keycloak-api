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
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                orgId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Invitations.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.OrganizationInvitationRepresentation]
            func get(realm: String, orgId: String, id: String) async throws(Keycloak.Failure) -> Keycloak.OrganizationInvitationRepresentation
            func delete(realm: String, orgId: String, id: String) async throws(Keycloak.Failure)
            func resend(realm: String, orgId: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Invitations: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "invitations"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Invitations.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Invitations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/members/{}/organizations")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "invitations"
        \.id
    }
}

extension KeycloakContracts3.Realms.Organizations.Invitations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "invitations"
        \.id
    }
}

extension KeycloakContracts3.Realms.Organizations.Invitations.Resend: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "invitations"
        \.id
        "resend"
    }
}

extension KeycloakContracts3.Realms.Organizations.Invitations {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Invitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var email: String?
        public var first: Int32?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var max: Int32?
        public var search: String?
        public var status: String?

        public init(email: String? = nil, first: Int32? = nil, firstName: String? = nil, lastName: String? = nil, max: Int32? = nil, search: String? = nil, status: String? = nil) {
            self.email = email
            self.first = first
            self.firstName = firstName
            self.lastName = lastName
            self.max = max
            self.search = search
            self.status = status
        }
    }
}
