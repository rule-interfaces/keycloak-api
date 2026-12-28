import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                orgId: String,
                groupId: String,
                _ query: KeycloakContracts3.Realms.Organizations.Groups.Members.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.MemberRepresentation]
            func add(realm: String, orgId: String, groupId: String, userId: String) async throws(Keycloak.Failure)
            func delete(realm: String, orgId: String, groupId: String, userId: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Members: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("admin/realms/{}/organizations/{}/groups/group-by-path/{}")
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "members"
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Groups.Members.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Members.Add: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "members"
        \.userId
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups"
        \.groupId
        "members"
        \.userId
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.Members {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Groups.Members.Request {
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
