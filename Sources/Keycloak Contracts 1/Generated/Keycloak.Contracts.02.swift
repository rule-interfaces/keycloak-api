public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.AttackDetection.BruteForce {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func delete(realm: String) async throws(Keycloak.Failure)
            func get(realm: String, userId: String) async throws(Keycloak.Failure) -> JSON
            func delete(realm: String, userId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.AttackDetection.BruteForce.Users: HTTP.Interface {}

extension KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealm: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "attack-detection/brute-force/users"
    }
}

extension KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "attack-detection/brute-force/users"
        \.userId
    }
}

extension KeycloakContracts1.Realms.AttackDetection.BruteForce.Users.DeleteRealmUserId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "attack-detection/brute-force/users"
        \.userId
    }
}
