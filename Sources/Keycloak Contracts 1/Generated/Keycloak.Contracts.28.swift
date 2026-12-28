public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientRegistrationPolicy: ClientRegistrationPolicy.Interface, Sendable {
        public protocol Interface {
            var providers: KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers { get }
        }
    }
}

extension KeycloakContracts1.Realms.ClientRegistrationPolicy: HTTP.Interface {}
