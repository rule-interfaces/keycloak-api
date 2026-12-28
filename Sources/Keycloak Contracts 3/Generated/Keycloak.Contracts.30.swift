public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InviteExistingUser: InviteExistingUser.Interface, Sendable {
        public protocol Interface {
            func create(
                realm: String,
                orgId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.CreateQuery,
                _ request: KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.Create
            ) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members/invite-existing-user"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.CreateQuery.self)
        HTTP.Body.form(KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
