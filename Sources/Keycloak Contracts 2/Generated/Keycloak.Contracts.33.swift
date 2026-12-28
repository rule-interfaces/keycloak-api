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

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotGranted: NotGranted.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                roleContainerId: String,
                _ query: KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "evaluate-scopes/scope-mappings"
        \.roleContainerId
        "not-granted"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var scope: String?

        public init(scope: String? = nil) {
            self.scope = scope
        }
    }
}
