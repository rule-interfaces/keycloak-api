public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OfflineSessionCount: OfflineSessionCount.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> [String: Int64]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.OfflineSessionCount: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.OfflineSessionCount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "offline-session-count"
    }
}
