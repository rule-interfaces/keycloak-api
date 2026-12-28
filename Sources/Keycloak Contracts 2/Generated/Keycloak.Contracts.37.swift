public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts2.Realms.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Installation: Installation.Interface, Sendable {
        public protocol Interface {
            var providers: KeycloakContracts2.Realms.Clients.Installation.Providers { get }
        }
    }
}

extension KeycloakContracts2.Realms.Clients.Installation: HTTP.Interface {}
