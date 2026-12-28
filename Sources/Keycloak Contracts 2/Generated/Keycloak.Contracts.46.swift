public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.ProtocolMappers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtocolValue: ProtocolValue.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, clientUuid: String, `protocol`: String) async throws(Keycloak.Failure) -> [Keycloak.ProtocolMapperRepresentation]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "protocol-mappers/protocol"
        \.`protocol`
    }
}
