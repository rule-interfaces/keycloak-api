import Coder_Macros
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
    public struct InviteUser: InviteUser.Interface, Sendable {
        public protocol Interface {
            func create(
                realm: String,
                orgId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.CreateQuery,
                _ request: KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.Create
            ) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteUser: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Members.InviteUser.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members/invite-user"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.CreateQuery.self)
        HTTP.Body.form(KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteUser {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?

        public init(clientId: String? = nil) {
            self.clientId = clientId
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var email: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?

        public init(email: String? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
