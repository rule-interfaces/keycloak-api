public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scheduled: Scheduled.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, resourceId: String) async throws(Keycloak.Failure) -> [Keycloak.WorkflowRepresentation]
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Scheduled: HTTP.Interface {}

extension KeycloakContracts4.Realms.Workflows.Scheduled.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "workflows/scheduled"
        \.resourceId
    }
}
