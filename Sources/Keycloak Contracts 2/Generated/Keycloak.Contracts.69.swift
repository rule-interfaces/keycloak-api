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

extension KeycloakContracts2.Realms.Components {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubComponentTypes: SubComponentTypes.Interface, Sendable {
        public protocol Interface {
            func list(
                realm: String,
                id: String,
                _ query: KeycloakContracts2.Realms.Components.SubComponentTypes.Request.ListQuery
            ) async throws(Keycloak.Failure) -> [Keycloak.ComponentTypeRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Components.SubComponentTypes: HTTP.Interface {}

extension KeycloakContracts2.Realms.Components.SubComponentTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "components"
        \.id
        "sub-component-types"
        HTTP.Query.form(KeycloakContracts2.Realms.Components.SubComponentTypes.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Components.SubComponentTypes {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Components.SubComponentTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}
