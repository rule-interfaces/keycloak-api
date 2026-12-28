public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccountUser: ServiceAccountUser.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.UserRepresentation
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ServiceAccountUser: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ServiceAccountUser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "service-account-user"
    }
}
