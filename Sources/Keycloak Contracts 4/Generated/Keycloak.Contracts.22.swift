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

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Composite: Composite.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                userId: String,
                _ query: KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite: HTTP.Interface {}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "users"
        \.userId
        "role-mappings/realm/composite"
        HTTP.Query.form(KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.Request.ListQuery.self)
    }
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite {
    public enum Request {}
}

extension KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?

        public init(briefRepresentation: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
        }
    }
}
