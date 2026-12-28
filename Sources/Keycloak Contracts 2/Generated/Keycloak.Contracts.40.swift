public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func create(realm: String, clientUuid: String, _ request: [String: String]) async throws(Keycloak.Failure)
            func delete(realm: String, clientUuid: String, node: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Nodes: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Nodes.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "nodes"
        HTTP.Body.json([String: String].self)
    }
}

extension KeycloakContracts2.Realms.Clients.Nodes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "nodes"
        \.node
    }
}
