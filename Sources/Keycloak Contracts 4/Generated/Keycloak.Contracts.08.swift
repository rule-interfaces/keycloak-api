public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var moveAfter: KeycloakContracts4.Realms.Users.Credentials.MoveAfter { get }
            var userLabel: KeycloakContracts4.Realms.Users.Credentials.UserLabel { get }
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [Keycloak.CredentialRepresentation]
            func delete(realm: String, userId: String, credentialId: String) async throws(Keycloak.Failure)
            func moveToFirst(realm: String, userId: String, credentialId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.Credentials: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "credentials"
    }
}

extension KeycloakContracts4.Realms.Users.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "credentials"
        \.credentialId
    }
}

extension KeycloakContracts4.Realms.Users.Credentials.MoveToFirst: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "credentials"
        \.credentialId
        "moveToFirst"
    }
}
