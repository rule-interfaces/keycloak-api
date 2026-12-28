public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ClientSecret {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotated: Rotated.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation
            func delete(realm: String, clientUuid: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ClientSecret.Rotated: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "client-secret/rotated"
    }
}

extension KeycloakContracts2.Realms.Clients.ClientSecret.Rotated.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "client-secret/rotated"
    }
}
