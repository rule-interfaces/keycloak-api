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

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Composite: Composite.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                clientUuid: String,
                client: String,
                _ query: KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "scope-mappings/clients"
        \.client
        "composite"
        HTTP.Query.form(KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("briefRepresentation")
        public var briefRepresentation: Bool?

        public init(briefRepresentation: Bool? = nil) {
            self.briefRepresentation = briefRepresentation
        }
    }
}
