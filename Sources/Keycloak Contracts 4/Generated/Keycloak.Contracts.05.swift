public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consents: Consents.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [JSON]
            func delete(realm: String, userId: String, client: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.Consents: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Consents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "consents"
    }
}

extension KeycloakContracts4.Realms.Users.Consents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "users"
        \.userId
        "consents"
        \.client
    }
}
