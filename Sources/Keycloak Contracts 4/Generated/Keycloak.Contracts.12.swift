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

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FederatedIdentityLinks: FederatedIdentityLinks.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                userId: String,
                _ query: KeycloakContracts4.Realms.Users.FederatedIdentityLinks.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.FederatedIdentityLinkRepresentation]
        }
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentityLinks: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.FederatedIdentityLinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "federated-identity-links"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.FederatedIdentityLinks.Request.ListQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.FederatedIdentityLinks {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.FederatedIdentityLinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var first: Int32?
        public var linked: Bool?
        public var max: Int32?
        public var search: String?

        public init(first: Int32? = nil, linked: Bool? = nil, max: Int32? = nil, search: String? = nil) {
            self.first = first
            self.linked = linked
            self.max = max
            self.search = search
        }
    }
}
