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

extension KeycloakContracts3.Realms.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, _ query: KeycloakContracts3.Realms.Organizations.Count.Request.GetQuery) async throws(Keycloak.Failure) -> Int64
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Count: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations/count"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Count.Request.GetQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Count {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var exact: Bool?
        @Named("identityProvider")
        public var identityProvider: String?
        public var q: String?
        public var search: String?

        public init(exact: Bool? = nil, identityProvider: String? = nil, q: String? = nil, search: String? = nil) {
            self.exact = exact
            self.identityProvider = identityProvider
            self.q = q
            self.search = search
        }
    }
}
