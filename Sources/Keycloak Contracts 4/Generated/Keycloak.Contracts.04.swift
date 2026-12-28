public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfiguredUserStorageCredentialTypes: ConfiguredUserStorageCredentialTypes.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, userId: String) async throws(Keycloak.Failure) -> [String]
        }
    }
}

extension KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "configured-user-storage-credential-types"
    }
}
