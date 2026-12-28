public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientScopeId: String, `protocol`: String) async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation]
        }
    }
}

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue: HTTP.Interface {}

extension KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "client-templates"
        \.clientScopeId
        "protocol-mappers/protocol"
        \.`protocol`
    }
}
