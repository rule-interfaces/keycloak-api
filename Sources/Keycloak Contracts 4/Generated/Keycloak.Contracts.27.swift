public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnmanagedAttributes: UnmanagedAttributes.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, userId: String) async throws(Keycloak.Failure) -> [String: [String]]
        }
    }
}

extension KeycloakContracts4.Realms.Users.UnmanagedAttributes: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.UnmanagedAttributes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "unmanagedAttributes"
    }
}
