public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Keycloak_Types

extension KeycloakContracts2.Realms.Clients.Installation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Providers: Providers.Interface, Sendable {
        public protocol Interface {
            func get(realm: String, clientUuid: String, providerId: String) async throws(Keycloak.Failure) -> [Byte]
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Installation.Providers: HTTP.Interface {}

extension KeycloakContracts2.Realms.Clients.Installation.Providers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "clients"
        \.clientUuid
        "installation/providers"
        \.providerId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Keycloak.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Keycloak.Failure.refusal)
    }
}
