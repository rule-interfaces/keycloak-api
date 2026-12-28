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

extension KeycloakContracts3.Realms.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, groupId: String, _ query: KeycloakContracts3.Realms.Groups.Members.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.UserRepresentation]
        }
    }
}

extension KeycloakContracts3.Realms.Groups.Members: HTTP.Interface {}

extension KeycloakContracts3.Realms.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "groups"
        \.groupId
        "members"
        HTTP.Query.form(KeycloakContracts3.Realms.Groups.Members.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Groups.Members {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Groups.Members.Request {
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
