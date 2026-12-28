public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts4.Realms.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migrate: Migrate.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, _ query: KeycloakContracts4.Realms.Workflows.Migrate.Request.CreateQuery) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Migrate: HTTP.Interface {}

extension KeycloakContracts4.Realms.Workflows.Migrate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "workflows/migrate"
        HTTP.Query.form(KeycloakContracts4.Realms.Workflows.Migrate.Request.CreateQuery.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Migrate {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Workflows.Migrate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var to: String?

        public init(from: String? = nil, to: String? = nil) {
            self.from = from
            self.to = to
        }
    }
}
