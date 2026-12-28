import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GroupByPath: GroupByPath.Interface, Sendable {
        public protocol Interface {
            func get(
                realm: String,
                orgId: String,
                path: String,
                _ query: KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Request.GetQuery
            ) async throws(Keycloak.Failure) -> Keycloak.GroupRepresentation
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.GroupByPath: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "groups/group-by-path"
        \.path
        HTTP.Query.form(KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Request.GetQuery.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Groups.GroupByPath {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Groups.GroupByPath.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?
        @Named("subGroupsCount")
        public var subGroupsCount: Bool?

        public init(briefRepresentation: Bool? = nil, subGroupsCount: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
            self.subGroupsCount = subGroupsCount
        }
    }
}
