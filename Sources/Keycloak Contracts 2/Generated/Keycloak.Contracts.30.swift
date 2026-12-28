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

extension KeycloakContracts2.Realms.Clients.EvaluateScopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateExampleUserinfo: GenerateExampleUserinfo.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String, _ query: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Request.GetQuery) async throws(Keycloak.Failure) -> JSON
        }
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "evaluate-scopes/generate-example-userinfo"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Request.GetQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var scope: String?
        @Named("userId")
        public var userId: String?

        public init(scope: String? = nil, userId: String? = nil) {
            self.scope = scope
            self.userId = userId
        }
    }
}
