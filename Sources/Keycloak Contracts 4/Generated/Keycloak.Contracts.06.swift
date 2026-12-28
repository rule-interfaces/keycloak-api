public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MoveAfter: MoveAfter.Interface, Sendable {
        public protocol Interface {
            func move(realm: String, userId: String, credentialId: String, newPreviousCredentialId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.Credentials.MoveAfter: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Credentials.MoveAfter.Move: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "users"
        \.userId
        "credentials"
        \.credentialId
        "moveAfter"
        \.newPreviousCredentialId
    }
}
