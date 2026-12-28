public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, alias: String, _ query: KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Request.GetQuery) async throws(Keycloak.Failure) -> [Byte]
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Export: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "export"
        HTTP.Query.form(KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Keycloak.Failure.refusal)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Export {
    public enum Request {}
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var format: String?

        public init(format: String? = nil) {
            self.format = format
        }
    }
}
