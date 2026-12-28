public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts4.Realms.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserLabel: UserLabel.Interface, Sendable {
        public protocol Interface {
            func replace(realm: String, userId: String, credentialId: String, _ request: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts4.Realms.Users.Credentials.UserLabel: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.Credentials.UserLabel.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "users"
        \.userId
        "credentials"
        \.credentialId
        "userLabel"
        HTTP.Body.Coded(HTTP.Body.Text())
    }
}
