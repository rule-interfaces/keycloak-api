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

extension KeycloakContracts3.Realms.RolesById {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Composites: Composites.Interface, Sendable {
        public protocol Interface {
            var clients: KeycloakContracts3.Realms.RolesById.Composites.Clients { get }
            var realm: KeycloakContracts3.Realms.RolesById.Composites.Realm { get }
            func list(realm: String, roleId: String, _ query: KeycloakContracts3.Realms.RolesById.Composites.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
            func create(realm: String, roleId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
            func delete(realm: String, roleId: String, _ request: [Keycloak.RoleRepresentation]) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.RolesById.Composites: HTTP.Interface {}

extension KeycloakContracts3.Realms.RolesById.Composites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "composites"
        HTTP.Query.form(KeycloakContracts3.Realms.RolesById.Composites.Request.ListQuery.self)
    }
}

extension KeycloakContracts3.Realms.RolesById.Composites.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "composites"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts3.Realms.RolesById.Composites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "roles-by-id"
        \.roleId
        "composites"
        HTTP.Body.json([Keycloak.RoleRepresentation].self)
    }
}

extension KeycloakContracts3.Realms.RolesById.Composites {
    public enum Request {}
}

extension KeycloakContracts3.Realms.RolesById.Composites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var first: Int32?
        public var max: Int32?
        public var search: String?

        public init(first: Int32? = nil, max: Int32? = nil, search: String? = nil) {
            self.first = first
            self.max = max
            self.search = search
        }
    }
}
