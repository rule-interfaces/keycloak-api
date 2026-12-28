public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSessionStats: ClientSessionStats.Interface, Sendable {
        public protocol Interface {
            func list(realm: String) async throws(Keycloak.Failure) -> [[String: String]]
        }
    }
}

extension KeycloakContracts1.Realms.ClientSessionStats: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientSessionStats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-session-stats"
    }
}
