public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecret: ClientSecret.Interface, Sendable {
        public protocol Interface {
            var rotated: KeycloakContracts2.Realms.Clients.ClientSecret.Rotated { get }
            func get(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation
            func create(realm: String, clientUuid: String) async throws(Keycloak.Failure) -> Keycloak.CredentialRepresentation
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ClientSecret: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ClientSecret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "client-secret"
    }
}

extension KeycloakContracts2.Realms.Clients.ClientSecret.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "client-secret"
    }
}
