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

extension KeycloakContracts3.Realms.Organizations.IdentityProviders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                orgId: String,
                alias: String,
                _ query: KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "identity-providers"
        \.alias
        "groups"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var exact: Bool?
        public var first: Int32?
        public var max: Int32?
        public var q: String?
        public var search: String?
        @Named("subGroupsCount")
        public var subGroupsCount: Bool?

        public init(briefRepresentation: Bool? = nil, exact: Bool? = nil, first: Int32? = nil, max: Int32? = nil, q: String? = nil, search: String? = nil, subGroupsCount: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
            self.exact = exact
            self.first = first
            self.max = max
            self.q = q
            self.search = search
            self.subGroupsCount = subGroupsCount
        }
    }
}
