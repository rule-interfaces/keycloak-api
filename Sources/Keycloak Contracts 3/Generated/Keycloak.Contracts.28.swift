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
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                memberId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmMemberIdQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation]
            func list(
                realm: String,
                orgId: String,
                memberId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmOrgIdQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation]
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmMemberId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations/members"
        \.memberId
        "organizations"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmMemberIdQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations.ListRealmOrgId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        \.memberId
        "organizations"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmOrgIdQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRealmMemberIdQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?

        public init(briefRepresentation: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRealmOrgIdQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?

        public init(briefRepresentation: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
        }
    }
}
