public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.Authentication.Flows.Executions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Execution: Execution.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, flowAlias: String, _ request: JSON) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution: HTTP.Interface {}

extension KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "authentication/flows"
        \.flowAlias
        "executions/execution"
        HTTP.Body.json(JSON.self)
    }
}
