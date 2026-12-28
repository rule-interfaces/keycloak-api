import Coder_Macros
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
    public struct Activate: Activate.Interface, Sendable {
        public protocol Interface {
            func run(realm: String, id: String, type: String, resourceId: String, _ query: KeycloakContracts4.Realms.Workflows.Activate.Request.RunQuery) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Activate: HTTP.Interface {}

extension KeycloakContracts4.Realms.Workflows.Activate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "workflows"
        \.id
        "activate"
        \.type
        \.resourceId
        HTTP.Query.form(KeycloakContracts4.Realms.Workflows.Activate.Request.RunQuery.self)
    }
}

extension KeycloakContracts4.Realms.Workflows.Activate {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Workflows.Activate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RunQuery: Hashable, Sendable, Form.Coded {
        @Named("notBefore")
        public var notBefore: String?

        public init(notBefore: String? = nil) {
            self.notBefore = notBefore
        }
    }
}
