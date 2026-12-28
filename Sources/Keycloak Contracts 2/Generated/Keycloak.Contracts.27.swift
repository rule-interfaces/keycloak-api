import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.EvaluateScopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateExampleAccessToken: GenerateExampleAccessToken.Interface, Sendable {
        public protocol Interface {
            func get(
                realm: String,
                clientUuid: String,
                _ query: KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Request.GetQuery
            ) async throws(Keycloak.Failure) -> Keycloak.AccessToken
        }
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "evaluate-scopes/generate-example-access-token"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Request.GetQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var audience: String?
        public var scope: String?
        @Named("userId")
        public var userId: String?

        public init(audience: String? = nil, scope: String? = nil, userId: String? = nil) {
            self.audience = audience
            self.scope = scope
            self.userId = userId
        }
    }
}
