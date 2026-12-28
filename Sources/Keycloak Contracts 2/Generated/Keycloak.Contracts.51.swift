import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                roleName: String,
                _ query: KeycloakContracts2.Realms.Clients.Roles.Groups.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Groups: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Roles.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "roles"
        \.roleName
        "groups"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.Roles.Groups.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.Roles.Groups {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.Roles.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        public var first: Int32?
        public var max: Int32?

        public init(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil) {
            self.briefRepresentation = briefRepresentation
            self.first = first
            self.max = max
        }
    }
}
