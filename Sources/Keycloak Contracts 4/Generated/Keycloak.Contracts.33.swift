public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts4.Realms.Workflows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func run(realm: String, id: String, type: String, resourceId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Workflows.Deactivate: HTTP.Interface {}

extension KeycloakContracts4.Realms.Workflows.Deactivate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "workflows"
        \.id
        "deactivate"
        \.type
        \.resourceId
    }
}
