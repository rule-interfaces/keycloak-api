public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.UserProfileMetadata
        }
    }
}

extension KeycloakContracts4.Realms.Users.Profile.Metadata: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Profile.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users/profile/metadata"
    }
}
